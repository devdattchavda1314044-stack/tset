class RecommendationProductModel {
  const RecommendationProductModel({
    required this.id,
    required this.image,
    this.imageAssets = const <String>[],
    required this.name,
    required this.unit,
    required this.price,
    this.mrp,
    this.discount,
    this.ratingCount,
    this.stockLabel,
    this.soldLabel,
    this.badge,
    this.attributes = const <String>[],
    this.seeMoreLabel = 'See more like this',
  });

  final String id;
  final String image;
  final List<String> imageAssets;
  final String name;
  final String unit;
  final String price;
  final String? mrp;
  final String? discount;
  final String? ratingCount;
  final String? stockLabel;
  final String? soldLabel;
  final String? badge;
  final List<String> attributes;
  final String? seeMoreLabel;

  List<String> get imageAssetsOrPrimary =>
      imageAssets.isEmpty ? <String>[image] : imageAssets;
}
