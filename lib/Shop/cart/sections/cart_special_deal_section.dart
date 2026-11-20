import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartSpecialDealSection extends StatelessWidget {
  const CartSpecialDealSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 548,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 36 * scale,
            child: Text(
              'Special deal for you!',
              style: CartTokens.textStyle(
                size: 36,
                weight: FontWeight.w800,
                color: CartTokens.text,
                heightPx: 51.2,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 33 * scale,
            top: 116 * scale,
            child: Container(
              width: 948 * scale,
              height: 398 * scale,
              decoration: BoxDecoration(
                color: const Color(0xFFF1EDFF),
                borderRadius: BorderRadius.circular(38 * scale),
              ),
            ),
          ),
          Positioned(
            left: 45 * scale,
            top: 128 * scale,
            child: Container(
              width: 924 * scale,
              height: 258 * scale,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(38 * scale),
              ),
            ),
          ),
          Positioned(
            left: 73 * scale,
            top: 154 * scale,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(36 * scale),
              child: Image.asset(
                'assets/shop/cart/2-44.png',
                width: 202 * scale,
                height: 202 * scale,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 309 * scale,
            top: 202 * scale,
            width: 440 * scale,
            child: Text(
              'Origami So Soft Special Offer -\n(Festive Box)',
              style: CartTokens.textStyle(
                size: 28,
                weight: FontWeight.w500,
                color: CartTokens.text,
                heightPx: 40,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 309 * scale,
            top: 280 * scale,
            child: Text(
              '₹49',
              style: CartTokens.textStyle(
                size: 30,
                weight: FontWeight.w800,
                color: CartTokens.text,
                heightPx: 38.4,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 381 * scale,
            top: 282 * scale,
            child: Text(
              '₹100',
              style: CartTokens.textStyle(
                size: 28,
                weight: FontWeight.w400,
                color: CartTokens.muted,
                heightPx: 35.84,
                scale: scale,
              ).copyWith(decoration: TextDecoration.lineThrough),
            ),
          ),
          Positioned(
            left: 763 * scale,
            top: 212 * scale,
            child: Container(
              width: 168 * scale,
              height: 88 * scale,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22 * scale),
                border: Border.all(color: CartTokens.green, width: 2 * scale),
              ),
              child: Text(
                'ADD',
                style: CartTokens.textStyle(
                  size: 28,
                  weight: FontWeight.w700,
                  color: CartTokens.green,
                  heightPx: 35.84,
                  scale: scale,
                ),
              ),
            ),
          ),
          Positioned(
            left: 57 * scale,
            top: 410 * scale,
            child: Container(
              width: 76 * scale,
              height: 76 * scale,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26 * scale),
              ),
              alignment: Alignment.center,
              child: Icon(Icons.lock_open, color: const Color(0xFF7546C8), size: 34 * scale),
            ),
          ),
          Positioned(
            left: 147 * scale,
            top: 428 * scale,
            child: Text(
              'Yay! Special deal unlocked.',
              style: CartTokens.textStyle(
                size: 28,
                weight: FontWeight.w400,
                color: const Color(0xFF574080),
                heightPx: 38.4,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 528 * scale,
            top: 428 * scale,
            child: Text(
              'Add this item to your cart',
              style: CartTokens.textStyle(
                size: 28,
                weight: FontWeight.w700,
                color: const Color(0xFF574080),
                heightPx: 37.12,
                scale: scale,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
