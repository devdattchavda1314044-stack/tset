import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartCancellationSection extends StatelessWidget {
  const CartCancellationSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 220,
      radius: 48,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 33 * scale,
          vertical: 18 * scale,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: 948 * scale,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  'Cancellation Policy',
                  style: CartTokens.textStyle(
                    size: 28,
                    weight: FontWeight.w700,
                    color: CartTokens.text,
                    heightPx: 35.84,
                    scale: scale,
                  ),
                ),
                SizedBox(height: 8 * scale),
                Text(
                  'Once order placed, any cancellation may result in a fee. In case of\nunexpected delays leading to order cancellation, a complete refund will\nbe provided.',
                  style: CartTokens.textStyle(
                    size: 26,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6D778B),
                    heightPx: 36,
                    scale: scale,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
