import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartCouponsSection extends StatelessWidget {
  const CartCouponsSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 116,
      radius: 38,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 42 * scale,
            child: Image.asset(
              'assets/shop/cart/2-516.png',
              width: 36 * scale,
              height: 36 * scale,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 79 * scale,
            top: 38 * scale,
            child: Text(
              'Use Coupons',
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
            left: 957 * scale,
            top: 44 * scale,
            child: Icon(Icons.chevron_right, size: 28 * scale, color: const Color(0xFF69778B)),
          ),
        ],
      ),
    );
  }
}
