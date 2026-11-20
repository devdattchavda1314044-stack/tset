class DeckUpProductModel {
  const DeckUpProductModel({
    required this.id,
    required this.nodeId,
    required this.imageAsset,
    required this.packQuantity,
    this.unitPrice,
    required this.price,
    required this.originalPrice,
    this.hasPriceDropTicket = false,
    required this.offerText,
    required this.title,
    this.featureTags = const <String>[],
    this.promotionText,
    required this.deliveryTime,
    this.stockCount,
    required this.discoveryActionLabel,
  });

  final String id;
  final String nodeId;
  final String imageAsset;
  final String packQuantity;
  final String? unitPrice;
  final String price;
  final String originalPrice;
  final bool hasPriceDropTicket;
  final String offerText;
  final String title;
  final List<String> featureTags;
  final String? promotionText;
  final String deliveryTime;
  final String? stockCount;
  final String discoveryActionLabel;
}
