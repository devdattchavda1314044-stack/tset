import 'package:flutter/material.dart';

class ProductListItem {
  final String id;
  final String name;
  final String packQuantity;
  final String imageAsset;
  final List<String> imageAssets;
  final String salePrice;
  final String? mrp;
  final String? discount;
  final String? unitPrice;
  final double rating;
  final String ratingCount;
  final String deliveryTime;
  final String? stockLeft;
  final bool isVegetarian;
  final bool isAd;
  final String? optionsText;
  final String? productBadgeText;
  final Color? productBadgeColor;
  final Color? productBadgeBgColor;
  final String? multipackText;
  final String? popularityText;
  final List<String>? benefitTags;
  final bool isWishlisted;

  const ProductListItem({
    required this.id,
    required this.name,
    required this.packQuantity,
    required this.imageAsset,
    this.imageAssets = const <String>[],
    required this.salePrice,
    this.mrp,
    this.discount,
    this.unitPrice,
    this.rating = 5.0,
    required this.ratingCount,
    required this.deliveryTime,
    this.stockLeft,
    this.isVegetarian = true,
    this.isAd = false,
    this.optionsText,
    this.productBadgeText,
    this.productBadgeColor,
    this.productBadgeBgColor,
    this.multipackText,
    this.popularityText,
    this.benefitTags,
    this.isWishlisted = false,
  });

  ProductListItem copyWith({
    String? id,
    String? name,
    String? packQuantity,
    String? imageAsset,
    List<String>? imageAssets,
    String? salePrice,
    String? mrp,
    String? discount,
    String? unitPrice,
    double? rating,
    String? ratingCount,
    String? deliveryTime,
    String? stockLeft,
    bool? isVegetarian,
    bool? isAd,
    String? optionsText,
    String? productBadgeText,
    Color? productBadgeColor,
    Color? productBadgeBgColor,
    String? multipackText,
    String? popularityText,
    List<String>? benefitTags,
    bool? isWishlisted,
  }) {
    return ProductListItem(
      id: id ?? this.id,
      name: name ?? this.name,
      packQuantity: packQuantity ?? this.packQuantity,
      imageAsset: imageAsset ?? this.imageAsset,
      imageAssets: imageAssets ?? this.imageAssets,
      salePrice: salePrice ?? this.salePrice,
      mrp: mrp ?? this.mrp,
      discount: discount ?? this.discount,
      unitPrice: unitPrice ?? this.unitPrice,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      stockLeft: stockLeft ?? this.stockLeft,
      isVegetarian: isVegetarian ?? this.isVegetarian,
      isAd: isAd ?? this.isAd,
      optionsText: optionsText ?? this.optionsText,
      productBadgeText: productBadgeText ?? this.productBadgeText,
      productBadgeColor: productBadgeColor ?? this.productBadgeColor,
      productBadgeBgColor: productBadgeBgColor ?? this.productBadgeBgColor,
      multipackText: multipackText ?? this.multipackText,
      popularityText: popularityText ?? this.popularityText,
      benefitTags: benefitTags ?? this.benefitTags,
      isWishlisted: isWishlisted ?? this.isWishlisted,
    );
  }

  /// Primary representative product card from Figma node 3:1767
  static const ProductListItem primaryCard = ProductListItem(
    id: '3:1767',
    name: 'Happilo Dhamaka\nDiwali Dry Fruits\nGift Pack',
    packQuantity: '245 g',
    imageAsset: 'assets/shop/product_list/products/product_1.png',
    salePrice: '₹699',
    mrp: '₹1,200',
    discount: '₹501 OFF',
    rating: 5.0,
    ratingCount: '563',
    deliveryTime: '8 mins',
    stockLeft: '3 left',
    isVegetarian: true,
    isAd: true,
    optionsText: '2 options',
  );
}
