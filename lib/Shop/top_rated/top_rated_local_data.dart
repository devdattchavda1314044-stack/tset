import 'dart:ui' show Rect;

import '../recommendations/data/product_recommendation.dart';
import '../recommendations/data/product_recommendation_repository.dart';
import '../recommendations/data/recommendation_product.dart';

/// Local (offline) data source for the Shop "Top rated" section.
///
/// Independent section data with the existing [ProductRecommendation] /
/// [RecommendationProduct] data model. Nothing is shared with the ice-cream
/// section — separate [sectionId], separate products, separate assets.
///
/// Uses real product images from `assets/shop/product_screen/` (588×671,
/// similar_product_*.png) and `assets/shop/cart/product_recommendations/`
/// (292×330). Photo boxes are sized to match each image's aspect ratio
/// within the 316-wide card panel, using [BoxFit.fill] like the ice-cream
/// section — no distortion, no cropping.
class TopRatedLocalRepository implements ProductRecommendationRepository {
  const TopRatedLocalRepository();

  /// Top rated product cards — independent of the ice-cream recommendations.
  ///
  /// Photo boxes are tuned to the actual image aspect ratios so
  /// [BoxFit.fill] renders them identically to the working ice-cream cards.
  static const List<RecommendationProduct> kTopRatedProducts = <
      RecommendationProduct>[
    // similar_product_1.png — 588×671 → aspect ~0.876
    RecommendationProduct(
      id: 'top-rated-1',
      name: 'Amul Roasted\nAlmond Ice Cream\nTub',
      image: 'assets/shop/product_screen/similar_product_1.png',
      imageAssets: <String>[
        'assets/shop/product_screen/similar_product_1.png',
        'assets/shop/product_screen/similar_product_2.png',
        'assets/shop/product_screen/similar_product_3.png',
      ],
      photoBox: Rect.fromLTWH(26, 70, 264, 240),
      quantity: '500 ml',
      price: '₹55',
      mrp: '₹65',
      discount: '15% OFF on MRP',
      optionsCount: 2,
      badge: 'No Added Sugar',
      delivery: '25 mins',
      cardHeight: 780,
    ),
    // similar_product_4.png — 588×671 → aspect ~0.876
    RecommendationProduct(
      id: 'top-rated-2',
      name: 'Choco Fudge\nBrownie Sundae',
      image: 'assets/shop/product_screen/similar_product_4.png',
      imageAssets: <String>[
        'assets/shop/product_screen/similar_product_4.png',
        'assets/shop/product_screen/similar_product_5.png',
      ],
      photoBox: Rect.fromLTWH(40, 49, 236, 270),
      quantity: '80 g',
      price: '₹120',
      mrp: '₹150',
      discount: '20% OFF on MRP',
      delivery: '25 mins',
      cardHeight: 780,
    ),
    // amul_chocominis.png — 292×330 → aspect ~0.885
    RecommendationProduct(
      id: 'top-rated-3',
      name: 'Amul Chocominis\nGift Pack',
      image: 'assets/shop/cart/product_recommendations/amul_chocominis.png',
      imageAssets: <String>[
        'assets/shop/cart/product_recommendations/amul_chocominis.png',
        'assets/shop/cart/product_recommendations/denver_hamilton.png',
      ],
      photoBox: Rect.fromLTWH(27, 77, 262, 200),
      quantity: '250 g',
      price: '₹299',
      mrp: '₹399',
      discount: 'Price Drop',
      priceDrop: true,
      delivery: '25 mins',
      cardHeight: 775,
    ),
    // denver_hamilton.png — 292×330
    RecommendationProduct(
      id: 'top-rated-4',
      name: 'Denver Hamilton\nPerfume Gift Set',
      image: 'assets/shop/cart/product_recommendations/denver_hamilton.png',
      imageAssets: <String>[
        'assets/shop/cart/product_recommendations/denver_hamilton.png',
        'assets/shop/cart/product_recommendations/galaxy_lamp.png',
      ],
      photoBox: Rect.fromLTWH(27, 76, 262, 201),
      quantity: '100 ml',
      price: '₹499',
      mrp: '₹699',
      discount: '28% OFF on MRP',
      optionsCount: 2,
      delivery: '25 mins',
      cardHeight: 775,
    ),
    // galaxy_lamp.png — 292×330
    RecommendationProduct(
      id: 'top-rated-5',
      name: 'Galaxy LED\nProjector Night Lamp',
      image: 'assets/shop/cart/product_recommendations/galaxy_lamp.png',
      imageAssets: <String>[
        'assets/shop/cart/product_recommendations/galaxy_lamp.png',
        'assets/shop/cart/product_recommendations/rose_petals.png',
      ],
      photoBox: Rect.fromLTWH(46, 49, 224, 262),
      quantity: '1 pc',
      price: '₹149',
      mrp: '₹180',
      discount: 'Price Drop',
      priceDrop: true,
      badge: 'Best Seller',
      lowStock: '3 left',
      delivery: '25 mins',
      cardHeight: 775,
    ),
    // paperpep_bag.png — 292×330
    RecommendationProduct(
      id: 'top-rated-6',
      name: 'PaperPep Premium\nGift Bags Pack',
      image: 'assets/shop/cart/product_recommendations/paperpep_bag.png',
      imageAssets: <String>[
        'assets/shop/cart/product_recommendations/paperpep_bag.png',
        'assets/shop/cart/product_recommendations/birthday_card.png',
      ],
      photoBox: Rect.fromLTWH(26, 78, 264, 200),
      quantity: '3 pcs',
      price: '₹199',
      mrp: '₹350',
      discount: '43% OFF on MRP',
      optionsCount: 2,
      delivery: '25 mins',
      cardHeight: 780,
    ),
  ];

  /// The single Top rated section, independent of ice-cream data.
  static const ProductRecommendation kTopRatedRecommendation =
      ProductRecommendation(
    id: 'top-rated-recommendations',
    title: 'Top rated',
    subtitle: 'Loved by thousands of customers',
    products: kTopRatedProducts,
    footerLabel: 'See all products',
    footerPreviews: <String>[
      'assets/shop/product_screen/similar_product_2.png',
      'assets/shop/product_screen/similar_product_5.png',
      'assets/shop/product_screen/similar_product_6.png',
    ],
    bottomPadding: 20.0,
  );

  @override
  Future<List<ProductRecommendation>> loadRecommendations() async =>
      const <ProductRecommendation>[kTopRatedRecommendation];

  @override
  Future<ProductRecommendation?> loadRecommendation(String sectionId) async {
    if (kTopRatedRecommendation.id == sectionId) {
      return kTopRatedRecommendation;
    }
    return null;
  }
}
