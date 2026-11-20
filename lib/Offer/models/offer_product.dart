import 'package:flutter/foundation.dart';

@immutable
class OfferProduct {
  const OfferProduct({
    required this.id,
    required this.name,
    required this.imageAsset,
    required this.packSize,
    required this.salePrice,
    required this.originalPrice,
    required this.savings,
    required this.tags,
    required this.deliveryEstimate,
    this.stockRemaining,
    this.photoCount = 1,
  });

  final String id;
  final String name;
  final String imageAsset;
  final String packSize;
  final String salePrice;
  final String originalPrice;
  final String savings;
  final List<String> tags;
  final String deliveryEstimate;
  final String? stockRemaining;
  final int photoCount;

  static const List<OfferProduct> catalog = <OfferProduct>[
    OfferProduct(
      id: 'iris-jar-candle',
      name: 'IRIS Jar Candle\n(Multi-fragrance)',
      imageAsset: 'assets/offer/products/iris_jar_candle.png',
      packSize: '4 pcs',
      salePrice: '₹499',
      originalPrice: '₹1,399',
      savings: '₹900 OFF',
      tags: <String>['Hand Poured', 'Paraffin Wax', 'Gift Ready Box'],
      deliveryEstimate: '8 mins',
      photoCount: 4,
    ),
    OfferProduct(
      id: 'lotus-diya-standing-urli',
      name: 'Lotus Diya Standing\nUrli Bowl Set -\nAksharveda',
      imageAsset: 'assets/offer/products/lotus_diya_urli.png',
      packSize: '2 pcs',
      salePrice: '₹599',
      originalPrice: '₹1,000',
      savings: '₹401 OFF',
      tags: <String>['Steel', '7.8" x 7.8" x 9"'],
      deliveryEstimate: '8 mins',
      stockRemaining: '1 left',
      photoCount: 2,
    ),
    OfferProduct(
      id: 'elegant-two-tier-urli',
      name: 'Elegant 2-Tier Urli Bowl\nwith Attached Diyas By\nAksharveda',
      imageAsset: 'assets/offer/products/elegant_2_tier_urli.png',
      packSize: '1 pc',
      salePrice: '₹499',
      originalPrice: '₹999',
      savings: 'Half Price',
      tags: <String>['Metal', '10" x 10"'],
      deliveryEstimate: '8 mins',
      photoCount: 4,
    ),
    OfferProduct(
      id: 'flower-shaped-urli-stand',
      name: 'Flower Shaped Urli\nStand Set - Aksharveda',
      imageAsset: 'assets/offer/products/flower_urli_stand.png',
      packSize: '2 pcs',
      salePrice: '₹449',
      originalPrice: '₹700',
      savings: '₹251 OFF',
      tags: <String>['Steel', '7.8" x 7.8" x 9"'],
      deliveryEstimate: '8 mins',
      stockRemaining: '2 left',
      photoCount: 2,
    ),
  ];
}
