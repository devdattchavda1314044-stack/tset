class PartyProductData {
  final String id;
  final String name;
  final String packSize;
  final String imageAsset;
  final List<String> imageAssets;
  final String currentPrice;
  final bool hasYellowPriceBadge;
  final String? originalPrice;
  final String? savings;
  final List<String> attributes;
  final String? ratingStars;
  final String? reviewCount;
  final String? recentSales;
  final String? deliveryEstimate;
  final String? stock;
  final String? relatedLabel;

  const PartyProductData({
    required this.id,
    required this.name,
    required this.packSize,
    required this.imageAsset,
    this.imageAssets = const <String>[],
    required this.currentPrice,
    this.hasYellowPriceBadge = false,
    this.originalPrice,
    this.savings,
    this.attributes = const [],
    this.ratingStars,
    this.reviewCount,
    this.recentSales,
    this.deliveryEstimate,
    this.stock,
    this.relatedLabel,
  });
}
