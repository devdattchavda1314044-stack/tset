import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartRecipientSection extends StatelessWidget {
  const CartRecipientSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 100,
      radius: 38,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 34 * scale,
            child: Text(
              'Order for Devdatt chavda, 7878331246',
              style: CartTokens.textStyle(
                size: 27,
                weight: FontWeight.w600,
                color: CartTokens.text,
                heightPx: 35.84,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 881 * scale,
            top: 34 * scale,
            child: Text(
              'Change',
              style: CartTokens.textStyle(
                size: 26,
                weight: FontWeight.w600,
                color: CartTokens.green,
                heightPx: 35.84,
                scale: scale,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
