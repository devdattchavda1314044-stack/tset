/// Data model for a product in the Figma "Top buys" section (node `3:13408`).
class TopBuysProductModel {
  const TopBuysProductModel({
    required this.id,
    required this.nodeId,
    required this.imageAsset,
    required this.packQuantity,
    this.isAd = false,
    required this.price,
    required this.originalPrice,
    this.hasPriceDropTicket = false,
    required this.offerText,
    required this.title,
    this.featureTags = const <String>[],
    this.rating,
    this.reviewCount,
    this.hasLowReturnRate = false,
    required this.deliveryTime,
    required this.stockCount,
    required this.discoveryActionLabel,
  });

  final String id;
  final String nodeId;
  final String imageAsset;
  final String packQuantity;
  final bool isAd;
  final String price;
  final String originalPrice;
  final bool hasPriceDropTicket;
  final String offerText;
  final String title;
  final List<String> featureTags;
  final double? rating;
  final String? reviewCount;
  final bool hasLowReturnRate;
  final String deliveryTime;
  final String stockCount;
  final String discoveryActionLabel;
}
