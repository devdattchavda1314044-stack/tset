import 'dart:ui' show Rect;

/// Data model for one product card inside the duplicated "Ice-cream product
/// recommendations" section — the independent second occurrence of the
/// Figma file `bottom_data`, page `Page 2`, root frame `5:2`
/// ("Ice-cream product recommendations", 1080 × 1910) rendered at the
/// absolute end of the Shop screen.
///
/// This is deliberately a separate implementation from
/// `lib/Shop/recommendations/data/recommendation_product.dart`: this folder
/// owns its models, repository and widgets end-to-end, so the two
/// occurrences of the same Figma UI can evolve independently (data source,
/// fields, behavior). The values mirror the same Figma cards (`5:4`–`5:9`),
/// so both occurrences render identically today.
///
/// The model is transport-agnostic so the same UI can be fed from the
/// bundled Figma data today and from the future Laravel REST API
/// (MySQL-backed) tomorrow. [fromJson] accepts today's asset paths
/// (`assets/...`) as well as future network URLs (`https://...`); the image
/// widget picks asset or network rendering from the scheme, so the UI never
/// needs to change.
///
/// Fields that are absent in Figma stay `null` and are simply not rendered
/// (e.g. card `5:6` has no MRP, no discount and no options tray); nothing
/// is invented downstream.
class DuplicateRecommendationProduct {
  /// Stable identifier — the Figma card node id locally, a database id via
  /// the API.
  final String id;

  /// Product name exactly as it must be rendered.
  ///
  /// The local data keeps Figma's explicit line breaks (e.g.
  /// `Get-A-Way Black\nForest Ice Cream\nCake Slice`); the API may supply
  /// plain text, which the card wraps naturally.
  final String name;

  /// Product photograph source: local asset path or absolute http(s) URL.
  final String image;
  final List<String> imageAssets;

  /// Box of the product photograph inside the card, in Figma design units
  /// at the 1080px reference width (e.g. 267 × 175 at (26, 99) for card
  /// `5:4`). Every card has its own photo box, so it is data, not layout.
  final Rect photoBox;

  /// Quantity label exactly as rendered (may contain explicit line breaks,
  /// e.g. `75 ml\nPack of 4` on card `5:6`).
  final String quantity;

  /// Selling price text exactly as rendered (e.g. `₹120`).
  final String price;

  /// Struck-through original price, or `null` when the card has none
  /// (card `5:6`).
  final String? mrp;

  /// Discount line under the price (`22% OFF on MRP`, or `Price Drop` on
  /// card `5:7`), or `null` when the card has none.
  final String? discount;

  /// Number of options shown in the tray above the ADD button bottom edge
  /// (`2` renders `2 options`), or `null` when the card has no tray.
  final int? optionsCount;

  /// Badge label (e.g. `No Added Sugar`), or `null` when the card has no
  /// badge.
  final String? badge;

  /// Whether the yellow price-drop highlight sits behind the price
  /// (card `5:7` only in the Figma data).
  final bool priceDrop;

  /// Low-stock label (e.g. `2 left`), or `null` when the card has none.
  final String? lowStock;

  /// Delivery estimate text (e.g. `25 mins`).
  final String delivery;

  /// Whether the vegetarian mark is shown.
  final bool isVeg;

  /// Visibility flag. Hidden products are skipped by the section view, so
  /// visibility can be toggled by the data source without touching widgets.
  final bool visible;

  /// Card frame height in design units at the 1080px reference width.
  /// Figma row 1 cards (`5:4`–`5:6`) are 780 tall, row 2 cards (`5:7`–`5:9`)
  /// 775 tall; the row renders at the tallest card it contains.
  final double cardHeight;

  const DuplicateRecommendationProduct({
    required this.id,
    required this.name,
    required this.image,
    this.imageAssets = const <String>[],
    required this.photoBox,
    required this.quantity,
    required this.price,
    required this.delivery,
    this.mrp,
    this.discount,
    this.optionsCount,
    this.badge,
    this.priceDrop = false,
    this.lowStock,
    this.isVeg = true,
    this.visible = true,
    this.cardHeight = 780.0,
  });

  DuplicateRecommendationProduct copyWith({
    String? id,
    String? name,
    String? image,
    Rect? photoBox,
    String? quantity,
    String? price,
    String? delivery,
    String? mrp,
    String? discount,
    bool? clearMrp,
    bool? clearDiscount,
    int? optionsCount,
    bool? clearOptionsCount,
    String? badge,
    bool? clearBadge,
    bool? priceDrop,
    String? lowStock,
    bool? clearLowStock,
    bool? isVeg,
    bool? visible,
    double? cardHeight,
  }) {
    return DuplicateRecommendationProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      photoBox: photoBox ?? this.photoBox,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      delivery: delivery ?? this.delivery,
      mrp: clearMrp == true ? null : (mrp ?? this.mrp),
      discount: clearDiscount == true ? null : (discount ?? this.discount),
      optionsCount:
          clearOptionsCount == true ? null : (optionsCount ?? this.optionsCount),
      badge: clearBadge == true ? null : (badge ?? this.badge),
      priceDrop: priceDrop ?? this.priceDrop,
      lowStock: clearLowStock == true ? null : (lowStock ?? this.lowStock),
      isVeg: isVeg ?? this.isVeg,
      visible: visible ?? this.visible,
      cardHeight: cardHeight ?? this.cardHeight,
    );
  }

  factory DuplicateRecommendationProduct.fromJson(Map<String, dynamic> json) {
    final Object? rawPhoto = json['photo_box'];
    return DuplicateRecommendationProduct(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      photoBox: rawPhoto is Map<String, dynamic>
          ? Rect.fromLTWH(
              (rawPhoto['x'] as num?)?.toDouble() ?? 0,
              (rawPhoto['y'] as num?)?.toDouble() ?? 0,
              (rawPhoto['width'] as num?)?.toDouble() ?? 0,
              (rawPhoto['height'] as num?)?.toDouble() ?? 0,
            )
          : Rect.zero,
      quantity: json['quantity']?.toString() ?? '',
      price: json['price']?.toString() ?? '',
      delivery: json['delivery']?.toString() ?? '',
      mrp: json['mrp']?.toString(),
      discount: json['discount']?.toString(),
      optionsCount:
          json['options_count'] is num ? (json['options_count'] as num).toInt() : null,
      badge: json['badge']?.toString(),
      priceDrop: json['price_drop'] is bool ? json['price_drop'] as bool : false,
      lowStock: json['low_stock']?.toString(),
      isVeg: json['is_veg'] is bool ? json['is_veg'] as bool : true,
      visible: json['visible'] is bool ? json['visible'] as bool : true,
      cardHeight: (json['card_height'] as num?)?.toDouble() ?? 780.0,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'image': image,
      'photo_box': <String, dynamic>{
        'x': photoBox.left,
        'y': photoBox.top,
        'width': photoBox.width,
        'height': photoBox.height,
      },
      'quantity': quantity,
      'price': price,
      'delivery': delivery,
      if (mrp != null) 'mrp': mrp,
      if (discount != null) 'discount': discount,
      if (optionsCount != null) 'options_count': optionsCount,
      if (badge != null) 'badge': badge,
      'price_drop': priceDrop,
      if (lowStock != null) 'low_stock': lowStock,
      'is_veg': isVeg,
      'visible': visible,
      'card_height': cardHeight,
    };
  }

  @override
  bool operator ==(Object other) {
    return other is DuplicateRecommendationProduct &&
        other.id == id &&
        other.name == name &&
        other.image == image &&
        other.photoBox == photoBox &&
        other.quantity == quantity &&
        other.price == price &&
        other.delivery == delivery &&
        other.mrp == mrp &&
        other.discount == discount &&
        other.optionsCount == optionsCount &&
        other.badge == badge &&
        other.priceDrop == priceDrop &&
        other.lowStock == lowStock &&
        other.isVeg == isVeg &&
        other.visible == visible &&
        other.cardHeight == cardHeight;
  }

  @override
  int get hashCode => Object.hash(id, name, image, photoBox, quantity, price,
      delivery, mrp, discount, optionsCount, badge, priceDrop, lowStock, isVeg,
      visible, cardHeight);

  @override
  String toString() =>
      'DuplicateRecommendationProduct($id, $name, $price)';
}
