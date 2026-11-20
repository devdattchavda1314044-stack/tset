import 'category_section.dart';
import 'category_section_repository.dart';
import 'shop_category.dart';

/// Local (offline) implementation of [CategorySectionRepository].
///
/// Supplies the exact Figma data of file `bottom_data`, page `Page 1`, root
/// frame `2:2` ("Category sections", 1080 × 2064), together with the image
/// crops exported from the artwork rectangles of each card
/// (`assets/shop/category_sections/…`, one PNG per category, native 1×).
///
/// This is the ONLY place where category names, asset paths and counts
/// exist. UI widgets receive everything through the repository, so a future
/// `RemoteCategorySectionRepository` (Laravel REST API) can replace this
/// class without any widget change.
class LocalCategorySectionRepository implements CategorySectionRepository {
  const LocalCategorySectionRepository();

  static const String _assetPrefix = 'assets/shop/category_sections';

  /// ── Section `2:3` — Grocery & Kitchen (1080 × 833) ─────────────────────
  static const List<ShopCategory> _groceryKitchen = [
    // Card 2:7, artwork 2:8
    ShopCategory(
      id: '2:7',
      name: 'Vegetables &\nFruits',
      image: '$_assetPrefix/category_vegetables_fruits.png',
    ),
    // Card 2:10, artwork 2:11
    ShopCategory(id: '2:10', name: 'Atta, Rice & Dal', image: '$_assetPrefix/category_atta_rice_dal.png'),
    // Card 2:13, artwork 2:14
    ShopCategory(
      id: '2:13',
      name: 'Oil, Ghee &\nMasala',
      image: '$_assetPrefix/category_oil_ghee_masala.png',
    ),
    // Card 2:16, artwork 2:17
    ShopCategory(
      id: '2:16',
      name: 'Dairy, Bread &\nEggs',
      image: '$_assetPrefix/category_dairy_bread_eggs.png',
    ),
    // Card 2:19, artwork 2:20
    ShopCategory(
      id: '2:19',
      name: 'Bakery &\nBiscuits',
      image: '$_assetPrefix/category_bakery_biscuits.png',
    ),
    // Card 2:22, artwork 2:23
    ShopCategory(
      id: '2:22',
      name: 'Dry Fruits &\nCereals',
      image: '$_assetPrefix/category_dry_fruits_cereals.png',
    ),
    // Card 2:25, artwork 2:26
    ShopCategory(
      id: '2:25',
      name: 'Chicken, Meat\n& Fish',
      image: '$_assetPrefix/category_chicken_meat_fish.png',
    ),
    // Card 2:28, artwork 2:29
    ShopCategory(
      id: '2:28',
      name: 'Kitchenware &\nAppliances',
      image: '$_assetPrefix/category_kitchenware_appliances.png',
    ),
  ];

  /// ── Section `2:4` — Snacks & Drinks (1080 × 833) ───────────────────────
  static const List<ShopCategory> _snacksDrinks = [
    // Card 2:42, artwork 2:43
    ShopCategory(
      id: '2:42',
      name: 'Chips &\nNamkeen',
      image: '$_assetPrefix/category_chips_namkeen.png',
    ),
    // Card 2:45, artwork 2:46
    ShopCategory(
      id: '2:45',
      name: 'Sweets &\nChocolates',
      image: '$_assetPrefix/category_sweets_chocolates.png',
    ),
    // Card 2:48, artwork 2:49
    ShopCategory(id: '2:48', name: 'Drinks & Juices', image: '$_assetPrefix/category_drinks_juices.png'),
    // Card 2:51, artwork 2:52
    ShopCategory(
      id: '2:51',
      name: 'Tea, Coffee &\nMilk Drinks',
      image: '$_assetPrefix/category_tea_coffee_milk_drinks.png',
    ),
    // Card 2:54, artwork 2:55
    ShopCategory(id: '2:54', name: 'Instant Food', image: '$_assetPrefix/category_instant_food.png'),
    // Card 2:57, artwork 2:58
    ShopCategory(
      id: '2:57',
      name: 'Sauces &\nSpreads',
      image: '$_assetPrefix/category_sauces_spreads.png',
    ),
    // Card 2:60, artwork 2:61
    ShopCategory(id: '2:60', name: 'Paan Corner', image: '$_assetPrefix/category_paan_corner.png'),
    // Card 2:63, artwork 2:64
    ShopCategory(
      id: '2:63',
      name: 'Ice Creams &\nMore',
      image: '$_assetPrefix/category_ice_creams_more.png',
    ),
  ];

  /// ── Section `2:5` — Beauty & Personal Care (1080 × 398) ────────────────
  /// The 4th label is stored verbatim from Figma (`2:76` reads exactly
  /// "Beauty &"); it must not be "fixed up" or extended.
  static const List<ShopCategory> _beautyPersonalCare = [
    // Card 2:67, artwork 2:68
    ShopCategory(id: '2:67', name: 'Bath & Body', image: '$_assetPrefix/category_bath_body.png'),
    // Card 2:70, artwork 2:71
    ShopCategory(id: '2:70', name: 'Hair', image: '$_assetPrefix/category_hair.png'),
    // Card 2:73, artwork 2:74
    ShopCategory(id: '2:73', name: 'Skin & Face', image: '$_assetPrefix/category_skin_face.png'),
    // Card 2:76, artwork 2:77 — verbatim Figma label ("Beauty &")
    ShopCategory(id: '2:76', name: 'Beauty &', image: '$_assetPrefix/category_beauty.png'),
  ];

  /// The three sections in Figma layer order (`2:3`, `2:4`, `2:5`).
  static const List<CategorySection> kShopCategorySections = [
    CategorySection(
      id: 'grocery-kitchen',
      title: 'Grocery & Kitchen',
      categories: _groceryKitchen,
      bottomPadding: 58.0,
    ),
    CategorySection(
      id: 'snacks-drinks',
      title: 'Snacks & Drinks',
      categories: _snacksDrinks,
      bottomPadding: 58.0,
    ),
    CategorySection(
      id: 'beauty-personal-care',
      title: 'Beauty & Personal Care',
      categories: _beautyPersonalCare,
      bottomPadding: 7.0,
    ),
  ];

  @override
  Future<List<CategorySection>> loadSections() async => kShopCategorySections;

  @override
  Future<CategorySection?> loadSection(String sectionId) async {
    for (final section in kShopCategorySections) {
      if (section.id == sectionId) {
        return section;
      }
    }
    return null;
  }
}
