import 'package:flutter/material.dart';

import 'recommendation_product_card.dart';
import 'recommendation_product_model.dart';

class ProductRecommendationsSection extends StatelessWidget {
  const ProductRecommendationsSection({super.key});

  static const double referenceWidth = 1080;
  static const double sectionWidth = 1014;
  static const double sectionRadius = 40;

  static const List<RecommendationProductModel> _products =
      <RecommendationProductModel>[
    RecommendationProductModel(
      id: 'rec-amul-chocominis',
       image: 'assets/shop/cart/product_recommendations/amul_chocominis.png',
       imageAssets: <String>[
         'assets/shop/cart/product_recommendations/amul_chocominis.png',
         'assets/shop/cart/product_recommendations/rose_petals.png',
         'assets/shop/cart/product_recommendations/birthday_card.png',
       ],
       name: 'Amul Chocominis\nChocolate Gift Pack',
      unit: '250 g',
      price: '\u20b9140',
      badge: 'Top Rated',
      ratingCount: '1.4 lac',
      stockLabel: '1 left',
    ),
    RecommendationProductModel(
      id: 'rec-rose-petals',
      image: 'assets/shop/cart/product_recommendations/rose_petals.png',
      name: 'Rose (Flowers &\nPetals)',
      unit: '100 g',
      price: '\u20b939',
      mrp: '\u20b947',
      discount: '17% OFF on MRP',
    ),
    RecommendationProductModel(
      id: 'rec-birthday-card',
      image: 'assets/shop/cart/product_recommendations/birthday_card.png',
      name: 'Mad Over Print\nBirthday Greeting\nCard',
      unit: '1 pc',
      price: '\u20b969',
      mrp: '\u20b999',
      discount: '30% OFF on MRP',
      badge: 'Top Rated',
      attributes: <String>['Paper', '8" x 5"'],
      ratingCount: '7,479',
      stockLabel: '2 left',
    ),
    RecommendationProductModel(
      id: 'rec-denver-hamilton',
      image: 'assets/shop/cart/product_recommendations/denver_hamilton.png',
      name: 'Denver Hamilton\nMen\'s Deodrant',
      unit: '150 ml',
      price: '\u20b9169',
      mrp: '\u20b9250',
      discount: '32% OFF on MRP',
      attributes: <String>['Mild', 'Woody'],
      ratingCount: '15,732',
      seeMoreLabel: 'All Deodorant',
    ),
    RecommendationProductModel(
      id: 'rec-paperpep-bag',
      image: 'assets/shop/cart/product_recommendations/paperpep_bag.png',
      name: 'Paperpep Flower\nPrint Cake Paper\nGift Bag',
      unit: '1 pc',
      price: '\u20b979',
      mrp: '\u20b990',
      discount: '12% OFF on MRP',
      ratingCount: '3,530',
      stockLabel: '1 left',
    ),
    RecommendationProductModel(
      id: 'rec-galaxy-lamp',
      image: 'assets/shop/cart/product_recommendations/galaxy_lamp.png',
      name: '3D Galaxy Crystal\nBall Night 3 W\nDecorative Lamp (...',
      unit: '3 W',
      price: '\u20b9169',
      mrp: '\u20b9999',
      discount: '\u20b9830 OFF',
      badge: 'Top Rated',
      attributes: <String>['USB-A'],
      ratingCount: '39,325',
      soldLabel: '11k+ sold last we...',
      stockLabel: '2 left',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.sizeOf(context).width / referenceWidth;
    final double s = scale;
    final double colWidth = 306 * s;
    final double firstGap = 22 * s;
    final double secondGap = 20 * s;

    return Container(
      width: sectionWidth * s,
      margin: EdgeInsets.only(left: 33 * s),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(sectionRadius * s),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 33 * s,
          top: 36 * s,
          right: 21 * s,
          bottom: 36 * s,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              'You might also like',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 36 * s,
                fontWeight: FontWeight.w800,
                height: 51.2 / 36,
                color: const Color(0xFF363636),
              ),
            ),
            SizedBox(height: (116 - 36 - 52) * s),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  width: colWidth,
                  child: RecommendationProductCard(
                    product: _products[0],
                    scale: s,
                    onAdd: () {},
                  ),
                ),
                SizedBox(width: firstGap),
                SizedBox(
                  width: colWidth,
                  child: RecommendationProductCard(
                    product: _products[1],
                    scale: s,
                    onAdd: () {},
                  ),
                ),
                SizedBox(width: secondGap),
                SizedBox(
                  width: colWidth,
                  child: RecommendationProductCard(
                    product: _products[2],
                    scale: s,
                    onAdd: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 50 * s),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  width: colWidth,
                  child: RecommendationProductCard(
                    product: _products[3],
                    scale: s,
                    onAdd: () {},
                  ),
                ),
                SizedBox(width: firstGap),
                SizedBox(
                  width: colWidth,
                  child: RecommendationProductCard(
                    product: _products[4],
                    scale: s,
                    onAdd: () {},
                  ),
                ),
                SizedBox(width: secondGap),
                SizedBox(
                  width: colWidth,
                  child: RecommendationProductCard(
                    product: _products[5],
                    scale: s,
                    onAdd: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
