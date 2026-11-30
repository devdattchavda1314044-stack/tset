class CartLineItem {
  const CartLineItem({
    required this.productId,
    required this.quantity,
    this.thumbnailAsset,
    this.name,
    this.price,
    this.mrp,
    this.unit,
  });

  final String productId;
  final int quantity;
  final String? thumbnailAsset;
  final String? name;
  final String? price;
  final String? mrp;
  final String? unit;

  CartLineItem copyWith({
    int? quantity,
    String? thumbnailAsset,
    String? name,
    String? price,
    String? mrp,
    String? unit,
  }) {
    return CartLineItem(
      productId: productId,
      quantity: quantity ?? this.quantity,
      thumbnailAsset: thumbnailAsset ?? this.thumbnailAsset,
      name: name ?? this.name,
      price: price ?? this.price,
      mrp: mrp ?? this.mrp,
      unit: unit ?? this.unit,
    );
  }
}
