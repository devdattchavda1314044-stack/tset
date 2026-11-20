import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartRecommendationCard {
  const CartRecommendationCard({
    required this.image,
    required this.unit,
    required this.price,
    required this.name,
    this.mrp,
    this.badge,
    this.offer,
    this.meta,
  });

  final String image;
  final String unit;
  final String price;
  final String name;
  final String? mrp;
  final String? badge;
  final String? offer;
  final String? meta;
}

class CartRecommendationsSection extends StatelessWidget {
  const CartRecommendationsSection({super.key, required this.scale});

  final double scale;

  static const List<CartRecommendationCard> cards = <CartRecommendationCard>[
    CartRecommendationCard(
      image: 'assets/shop/cart/2-101.png',
      unit: '250 g',
      price: '₹140',
      name: 'Amul Chocominis\nChocolate Gift Pack',
      badge: 'Top Rated',
      meta: '1.4 lac',
    ),
    CartRecommendationCard(
      image: 'assets/shop/cart/2-144.png',
      unit: '100 g',
      price: '₹39',
      mrp: '₹47',
      name: 'Rose (Flowers &\nPetals)',
      offer: '17% OFF on MRP',
    ),
    CartRecommendationCard(
      image: 'assets/shop/cart/2-166.png',
      unit: '1 pc',
      price: '₹69',
      mrp: '₹99',
      name: 'Mad Over Print\nBirthday Greeting\nCard',
      badge: 'Top Rated',
      offer: '30% OFF on MRP',
      meta: '7,479',
    ),
    CartRecommendationCard(
      image: 'assets/shop/cart/2-215.png',
      unit: '150 ml',
      price: '₹169',
      mrp: '₹250',
      name: "Denver Hamilton\nMen's Deodrant",
      offer: '32% OFF on MRP',
      meta: '15,732',
    ),
    CartRecommendationCard(
      image: 'assets/shop/cart/2-257.png',
      unit: '1 pc',
      price: '₹79',
      mrp: '₹90',
      name: 'Paperpep Flower\nPrint Cake Paper\nGift Bag',
      offer: '12% OFF on MRP',
      meta: '3,530',
    ),
    CartRecommendationCard(
      image: 'assets/shop/cart/2-300.png',
      unit: '3 W',
      price: '₹169',
      mrp: '₹999',
      name: '3D Galaxy Crystal\nBall Night 3 W\nDecorative Lamp',
      badge: 'Top Rated',
      offer: '₹830 OFF',
      meta: '39,325',
    ),
    CartRecommendationCard(
      image: 'assets/shop/cart/2-352.png',
      unit: '4.2 g',
      price: '₹367',
      mrp: '₹399',
      name: 'Mamaearth Creamy\nMatte Long Stay\nLipstick (Rose Nude)',
      offer: '8% OFF on MRP',
      meta: '4,435',
    ),
    CartRecommendationCard(
      image: 'assets/shop/cart/2-397.png',
      unit: 'Dried',
      price: '₹119',
      mrp: '₹299',
      name: 'Rooted Single Red\nRose Dried Flower\nBouquet',
      offer: '₹180 OFF',
      meta: '8,658',
    ),
    CartRecommendationCard(
      image: 'assets/shop/cart/2-437.png',
      unit: '100 ml',
      price: '₹245',
      mrp: '₹349',
      name: 'Be Neude Detanning\nand Brightening Gel\nFace Wash',
      offer: '₹104 OFF',
      meta: '1,106',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 3046,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 36 * scale,
            child: Text(
              'You might also like',
              style: CartTokens.textStyle(
                size: 36,
                weight: FontWeight.w800,
                color: CartTokens.text,
                heightPx: 51.2,
                scale: scale,
              ),
            ),
          ),
          for (int i = 0; i < cards.length; i++)
            Positioned(
              left: (33 + (i % 3) * 328) * scale,
              top: (116 + (i ~/ 3) * 906) * scale,
              child: _RecCard(card: cards[i], scale: scale),
            ),
          Positioned(
            left: 33 * scale,
            top: 2892 * scale,
            child: Container(
              width: 948 * scale,
              height: 116 * scale,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FD),
                borderRadius: BorderRadius.circular(30 * scale),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Image.asset(
                    'assets/shop/cart/2-482.png',
                    width: 166 * scale,
                    height: 86 * scale,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(width: 16 * scale),
                  Text(
                    'See all products',
                    style: CartTokens.textStyle(
                      size: 28,
                      weight: FontWeight.w600,
                      color: CartTokens.text,
                      heightPx: 36,
                      scale: scale,
                    ),
                  ),
                  SizedBox(width: 8 * scale),
                  Icon(Icons.chevron_right, size: 22 * scale, color: CartTokens.muted),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecCard extends StatelessWidget {
  const _RecCard({required this.card, required this.scale});

  final CartRecommendationCard card;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 306 * scale,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Stack(
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(24 * scale),
                child: Image.asset(
                  card.image,
                  width: 292 * scale,
                  height: 330 * scale,
                  fit: BoxFit.cover,
                ),
              ),
              if (card.badge != null)
                Positioned(
                  left: 0,
                  top: 0,
                  child: Container(
                    height: 48 * scale,
                    padding: EdgeInsets.symmetric(horizontal: 12 * scale),
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(color: Color(0xFFFFF4D6)),
                    child: Text(
                      card.badge!,
                      style: CartTokens.textStyle(
                        size: 20,
                        weight: FontWeight.w700,
                        color: const Color(0xFF94601C),
                        heightPx: 26,
                        scale: scale,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Container(
            width: 292 * scale,
            height: 76 * scale,
            color: const Color(0xFFF8F8FC),
            padding: EdgeInsets.symmetric(horizontal: 16 * scale),
            alignment: Alignment.centerLeft,
            child: Text(
              card.unit,
              style: CartTokens.textStyle(
                size: 24,
                weight: FontWeight.w600,
                color: CartTokens.text,
                heightPx: 31,
                scale: scale,
              ),
            ),
          ),
          SizedBox(height: 16 * scale),
          Text(
            card.price,
            style: CartTokens.textStyle(
              size: 40,
              weight: FontWeight.w700,
              color: CartTokens.text,
              heightPx: 52,
              scale: scale,
            ),
          ),
          Text(
            card.name,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: CartTokens.textStyle(
              size: 27,
              weight: FontWeight.w500,
              color: CartTokens.text,
              heightPx: 36,
              scale: scale,
            ),
          ),
          if (card.offer != null)
            Text(
              card.offer!,
              style: CartTokens.textStyle(
                size: 22,
                weight: FontWeight.w600,
                color: const Color(0xFF276FDF),
                heightPx: 30,
                scale: scale,
              ),
            ),
        ],
      ),
    );
  }
}
