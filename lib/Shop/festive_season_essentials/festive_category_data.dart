/// Data definition for one "Festive Season Essentials" category card.
///
/// Source of truth: Figma file `sub-part`, page `Page 2` (`58:2`),
/// root frame `60:2` ("Festive season essentials — editable").
///
/// The four cards always render in Figma's original order:
/// Get Ready → Home Cleaning → Cooking Essentials → House Party.
class FestiveCategoryData {
  /// Figma node id of the card frame (e.g. `60:20`).
  final String cardNodeId;

  /// Figma node id of the cropped product artwork rectangle (e.g. `60:22`).
  final String artworkNodeId;

  /// Card label with the exact line breaks used in Figma (e.g. `Get\nReady`).
  final String label;

  /// Asset path of the artwork exported from the artwork rectangle node
  /// at 2× scale (crop behavior baked into the PNG).
  final String asset;

  const FestiveCategoryData({
    required this.cardNodeId,
    required this.artworkNodeId,
    required this.label,
    required this.asset,
  });
}

/// The four festive season categories in Figma layer order (60:20, 60:23,
/// 60:26, 60:29) with their artwork rectangles (60:22, 60:25, 60:28, 60:31).
const List<FestiveCategoryData> kFestiveSeasonCategories = [
  FestiveCategoryData(
    cardNodeId: '60:20',
    artworkNodeId: '60:22',
    label: 'Get\nReady',
    asset: 'assets/shop/festive_season_essentials/product_get_ready_2x.png',
  ),
  FestiveCategoryData(
    cardNodeId: '60:23',
    artworkNodeId: '60:25',
    label: 'Home\nCleaning',
    asset: 'assets/shop/festive_season_essentials/product_home_cleaning_2x.png',
  ),
  FestiveCategoryData(
    cardNodeId: '60:26',
    artworkNodeId: '60:28',
    label: 'Cooking\nEssentials',
    asset: 'assets/shop/festive_season_essentials/product_cooking_essentials_2x.png',
  ),
  FestiveCategoryData(
    cardNodeId: '60:29',
    artworkNodeId: '60:31',
    label: 'House\nParty',
    asset: 'assets/shop/festive_season_essentials/product_house_party_2x.png',
  ),
];
