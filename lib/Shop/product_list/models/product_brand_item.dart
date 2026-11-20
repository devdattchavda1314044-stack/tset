class ProductBrandItem {
  final String id;
  final String name;
  final String imageAsset;

  const ProductBrandItem({
    required this.id,
    required this.name,
    required this.imageAsset,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductBrandItem &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          imageAsset == other.imageAsset;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ imageAsset.hashCode;
}
