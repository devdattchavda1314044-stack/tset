import 'dart:ui' show Rect;

import 'duplicate_product_recommendation.dart';
import 'duplicate_product_recommendation_repository.dart';
import 'duplicate_recommendation_product.dart';

/// Local (offline) implementation of
/// [DuplicateProductRecommendationRepository].
///
/// Supplies the exact Figma data of file `bottom_data`, page `Page 2`,
/// root frame `5:2` ("Ice-cream product recommendations", 1080 × 1910) for
/// the duplicated section at the absolute end of the Shop screen. The image
/// crops are the same PNG exports the first occurrence uses
/// (`assets/shop/recommendations/…`, one PNG per product, native 1×) — the
/// files are identical to the Figma source, so no duplicate asset files
/// were created.
///
/// Absent Figma fields are kept absent — card `5:6` has no MRP, no discount
/// and no options tray; card `5:5` has no badge; only card `5:7` carries
/// the price-drop highlight; only card `5:9` carries the low-stock label.
/// Nothing is invented downstream.
///
/// This is the ONLY place where the duplicate section's product names,
/// prices, asset paths and counts exist. UI widgets receive everything
/// through the repository, so a future remote (Laravel REST API)
/// implementation of [DuplicateProductRecommendationRepository] can replace
/// this class without any widget change.
class LocalDuplicateProductRecommendationRepository
    implements DuplicateProductRecommendationRepository {
  const LocalDuplicateProductRecommendationRepository();

  static const String _assetPrefix = 'assets/shop/recommendations';

  /// ── Card `5:4` — Black forest cake slice (326 × 780) ──────────────────
  static const DuplicateRecommendationProduct blackForestCakeSlice =
      DuplicateRecommendationProduct(
        id: '5:4',
        name: 'Get-A-Way Black\nForest Ice Cream\nCake Slice',
        image: '$_assetPrefix/rec_black_forest_cake_slice.png',
        imageAssets: <String>[
          '$_assetPrefix/rec_black_forest_cake_slice.png',
          '$_assetPrefix/rec_death_by_chocolate_cake_jar.png',
          '$_assetPrefix/rec_lotte_popsicle.png',
        ],
        photoBox: Rect.fromLTWH(26, 99, 267, 175),
        quantity: '150 ml',
        price: '₹120',
        mrp: '₹155',
        discount: '22% OFF on MRP',
        optionsCount: 2,
        badge: 'No Added Sugar',
        delivery: '25 mins',
        cardHeight: 780,
      );

  /// ── Card `5:5` — Death by chocolate cake jar (326 × 780) ──────────────
  static const DuplicateRecommendationProduct deathByChocolateCakeJar =
      DuplicateRecommendationProduct(
        id: '5:5',
        name: 'Get-A-Way Death\nBy Chocolate Cake\nJar',
        image: '$_assetPrefix/rec_death_by_chocolate_cake_jar.png',
        photoBox: Rect.fromLTWH(26, 74, 267, 205),
        quantity: '80 g',
        price: '₹173',
        mrp: '₹230',
        discount: '24% OFF on MRP',
        optionsCount: 2,
        delivery: '25 mins',
        cardHeight: 780,
      );

  /// ── Card `5:6` — Lotte ice cream popsicle (326 × 780) ─────────────────
  /// No MRP, no discount, no options tray, no badge — exactly as in Figma.
  static const DuplicateRecommendationProduct lottePopsicle =
      DuplicateRecommendationProduct(
        id: '5:6',
        name: 'Lotte Orange &\nStrawberry Ice\nCream Popsicle',
        image: '$_assetPrefix/rec_lotte_popsicle.png',
        photoBox: Rect.fromLTWH(69, 49, 179, 265),
        quantity: '75 ml\nPack of 4',
        price: '₹80',
        delivery: '25 mins',
        cardHeight: 780,
      );

  /// ── Card `5:7` — Tiramisu jar (326 × 775) ─────────────────────────────
  /// Carries the price-drop highlight and no options tray.
  static const DuplicateRecommendationProduct tiramisuJar =
      DuplicateRecommendationProduct(
        id: '5:7',
        name: 'Get-A-Way Tiramisu\nJar',
        image: '$_assetPrefix/rec_tiramisu_jar.png',
        photoBox: Rect.fromLTWH(27, 77, 266, 200),
        quantity: '80 g',
        price: '₹150',
        mrp: '₹200',
        discount: 'Price Drop',
        priceDrop: true,
        delivery: '25 mins',
        cardHeight: 775,
      );

  /// ── Card `5:8` — Blueberry cheesecake jar (326 × 775) ─────────────────
  static const DuplicateRecommendationProduct blueberryCheesecakeJar =
      DuplicateRecommendationProduct(
        id: '5:8',
        name: 'Get-A-Way\nBlueberry\nCheesecake Jar',
        image: '$_assetPrefix/rec_blueberry_cheesecake_jar.png',
        photoBox: Rect.fromLTWH(27, 76, 266, 201),
        quantity: '80 g',
        price: '₹188',
        mrp: '₹250',
        discount: '24% OFF on MRP',
        optionsCount: 2,
        delivery: '25 mins',
        cardHeight: 775,
      );

  /// ── Card `5:9` — Dark truffle ice cream stick (326 × 775) ─────────────
  /// Carries the badge and the low-stock indicator.
  static const DuplicateRecommendationProduct darkTruffleIceCreamStick =
      DuplicateRecommendationProduct(
        id: '5:9',
        name: 'Get-A-Way Dark\nTruffle Ice Cream\nStick',
        image: '$_assetPrefix/rec_dark_truffle_stick.png',
        photoBox: Rect.fromLTWH(46, 49, 229, 262),
        quantity: '70 ml',
        price: '₹89',
        mrp: '₹120',
        discount: '25% OFF on MRP',
        optionsCount: 2,
        badge: 'No Added Sugar',
        lowStock: '2 left',
        delivery: '25 mins',
        cardHeight: 775,
      );

  /// The six cards in Figma layer order (`5:4`–`5:9`).
  static const List<DuplicateRecommendationProduct>
  kDuplicateRecommendationProducts = <DuplicateRecommendationProduct>[
    blackForestCakeSlice,
    deathByChocolateCakeJar,
    lottePopsicle,
    tiramisuJar,
    blueberryCheesecakeJar,
    darkTruffleIceCreamStick,
  ];

  /// The single duplicated recommendation section, with the exact heading
  /// (`5:11`, `5:12`) and footer (`5:10`) content, under its own distinct
  /// section id.
  static const DuplicateProductRecommendation kDuplicateIceCreamRecommendation =
      DuplicateProductRecommendation(
        id: 'ice-cream-recommendations-duplicate',
        title: 'Indulgent ice-cream you must try',
        subtitle: 'Because you bought ice cream tub',
        products: kDuplicateRecommendationProducts,
        footerLabel: 'See all products',
        footerPreviews: <String>[
          '$_assetPrefix/rec_preview_1.png',
          '$_assetPrefix/rec_preview_2.png',
          '$_assetPrefix/rec_preview_3.png',
        ],
        bottomPadding: 20.0,
      );

  @override
  Future<List<DuplicateProductRecommendation>> loadRecommendations() async =>
      const <DuplicateProductRecommendation>[kDuplicateIceCreamRecommendation];

  @override
  Future<DuplicateProductRecommendation?> loadRecommendation(
    String sectionId,
  ) async {
    if (kDuplicateIceCreamRecommendation.id == sectionId) {
      return kDuplicateIceCreamRecommendation;
    }
    return null;
  }
}
