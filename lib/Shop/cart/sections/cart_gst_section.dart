import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartGstSection extends StatelessWidget {
  const CartGstSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 166,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 28 * scale,
            child: Image.asset(
              'assets/shop/cart/2-578.png',
              width: 100 * scale,
              height: 100 * scale,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 167 * scale,
            top: 38 * scale,
            child: Text(
              'Add GSTIN',
              style: CartTokens.textStyle(
                size: 34,
                weight: FontWeight.w700,
                color: CartTokens.text,
                heightPx: 43.52,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 167 * scale,
            top: 86 * scale,
            width: 627 * scale,
            child: Text(
              'Claim GST input credit up to 18% on your order',
              style: CartTokens.textStyle(
                size: 27,
                weight: FontWeight.w400,
                color: const Color(0xFF8B93A5),
                heightPx: 34.56,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            right: 33 * scale,
            top: 66 * scale,
            child: Icon(Icons.chevron_right, size: 28 * scale, color: const Color(0xFF69778B)),
          ),
        ],
      ),
    );
  }
}
