class WishlistProductModel {
  const WishlistProductModel({
    required this.id,
    required this.image,
    this.imageAssets = const <String>[],
    required this.name,
    required this.unit,
    required this.price,
    this.mrp,
    this.inStock = true,
  });

  final String id;
  final String image;
  final List<String> imageAssets;
  final String name;
  final String unit;
  final String price;
  final String? mrp;
  final bool inStock;

  List<String> get imageAssetsOrPrimary =>
      imageAssets.isEmpty ? <String>[image] : imageAssets;
}
