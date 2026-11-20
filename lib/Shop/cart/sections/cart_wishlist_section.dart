import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartWishlistSection extends StatelessWidget {
  const CartWishlistSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 676,
      radius: 44,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 36 * scale,
            child: Text(
              'Your wishlist',
              style: CartTokens.textStyle(
                size: 36,
                weight: FontWeight.w800,
                color: CartTokens.text,
                heightPx: 51.2,
                scale: scale,
              ),
            ),
          ),
          _WishTile(
            scale: scale,
            left: 33,
            image: 'assets/shop/cart/2-488.png',
            unit: '200 ml',
            price: '₹158',
            mrp: '₹220',
            name: 'Biotique Apricot\nRefreshing Body\nWash',
            inStock: true,
          ),
          _WishTile(
            scale: scale,
            left: 321,
            image: 'assets/shop/cart/2-501.png',
            unit: '200 ml',
            price: '₹160',
            mrp: '₹220',
            name: 'Biotique Almond\nOil Ultra Rich Body\nWash',
            inStock: false,
          ),
        ],
      ),
    );
  }
}

class _WishTile extends StatelessWidget {
  const _WishTile({
    required this.scale,
    required this.left,
    required this.image,
    required this.unit,
    required this.price,
    required this.mrp,
    required this.name,
    required this.inStock,
  });

  final double scale;
  final double left;
  final String image;
  final String unit;
  final String price;
  final String mrp;
  final String name;
  final bool inStock;

  @override
  Widget build(BuildContext context) {
    final Color nameColor = inStock ? CartTokens.text : const Color(0xFF8D8D8D);
    return Stack(
      children: <Widget>[
        Positioned(
          left: left * scale,
          top: 116 * scale,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24 * scale),
            child: Image.asset(
              image,
              width: 250 * scale,
              height: 250 * scale,
              fit: BoxFit.cover,
            ),
          ),
        ),
        if (!inStock)
          Positioned(
            left: left * scale,
            top: 116 * scale,
            child: Container(
              width: 152 * scale,
              height: 50 * scale,
              alignment: Alignment.center,
              color: const Color(0xFF70768A),
              child: Text(
                'Out of stock',
                style: CartTokens.textStyle(
                  size: 20,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  heightPx: 26,
                  scale: scale,
                ),
              ),
            ),
          ),
        Positioned(
          left: left * scale,
          top: 366 * scale,
          child: Container(
            width: 250 * scale,
            height: 88 * scale,
            decoration: BoxDecoration(
              color: const Color(0xFFF8F8FC),
              border: Border.all(color: const Color(0xFFE8E8EF), width: 2 * scale),
            ),
            padding: EdgeInsets.only(left: 24 * scale),
            alignment: Alignment.centerLeft,
            child: Text(
              unit,
              style: CartTokens.textStyle(
                size: 24,
                weight: FontWeight.w500,
                color: inStock ? CartTokens.text : const Color(0xFF8B8B8B),
                heightPx: 31,
                scale: scale,
              ),
            ),
          ),
        ),
        Positioned(
          left: (left + 162) * scale,
          top: 362 * scale,
          child: Container(
            width: 100 * scale,
            height: 98 * scale,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22 * scale),
              border: Border.all(color: CartTokens.green, width: 2 * scale),
            ),
            child: Icon(
              inStock ? Icons.add : Icons.notifications_none,
              color: CartTokens.green,
              size: 36 * scale,
            ),
          ),
        ),
        Positioned(
          left: left * scale,
          top: 478 * scale,
          child: Row(
            children: <Widget>[
              Text(
                price,
                style: CartTokens.textStyle(
                  size: 36,
                  weight: FontWeight.w700,
                  color: nameColor,
                  heightPx: 47,
                  scale: scale,
                ),
              ),
              SizedBox(width: 10 * scale),
              Text(
                mrp,
                style: CartTokens.textStyle(
                  size: 24,
                  weight: FontWeight.w400,
                  color: const Color(0xFF748095),
                  heightPx: 31,
                  scale: scale,
                ).copyWith(decoration: TextDecoration.lineThrough),
              ),
            ],
          ),
        ),
        Positioned(
          left: left * scale,
          top: 524 * scale,
          width: 270 * scale,
          child: Text(
            name,
            style: CartTokens.textStyle(
              size: 26,
              weight: FontWeight.w500,
              color: nameColor,
              heightPx: 36,
              scale: scale,
            ),
          ),
        ),
      ],
    );
  }
}
