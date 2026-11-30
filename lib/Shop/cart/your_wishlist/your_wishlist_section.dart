import 'package:flutter/material.dart';

import 'wishlist_product_card.dart';
import 'wishlist_product_model.dart';

class YourWishlistSection extends StatelessWidget {
  const YourWishlistSection({super.key});

  static const double referenceWidth = 1080;
  static const double sectionWidth = 1014;
  static const double sectionRadius = 44;

  static const List<WishlistProductModel> _products = <WishlistProductModel>[
    WishlistProductModel(
      id: 'wish-biotique-apricot',
      image: 'assets/shop/cart/your_wishlist/biotique_apricot.png',
      name: 'Biotique Apricot\nRefreshing Body\nWash',
      unit: '200 ml',
      price: '\u20b9158',
      mrp: '\u20b9220',
      inStock: true,
    ),
    WishlistProductModel(
      id: 'wish-biotique-almond',
      image: 'assets/shop/cart/your_wishlist/biotique_almond.png',
      name: 'Biotique Almond\nOil Ultra Rich Body\nWash',
      unit: '200 ml',
      price: '\u20b9160',
      mrp: '\u20b9220',
      inStock: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.sizeOf(context).width / referenceWidth;
    final double s = scale;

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
          right: 33 * s,
          bottom: 36 * s,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              'Your wishlist',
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
                WishlistProductCard(
                  product: _products[0],
                  scale: s,
                  onAdd: () {},
                ),
                SizedBox(width: (321 - 33 - 250) * s),
                WishlistProductCard(
                  product: _products[1],
                  scale: s,
                  onNotify: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
