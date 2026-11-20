import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartPartnerTipSection extends StatelessWidget {
  const CartPartnerTipSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 456,
      child: Stack(
        children: <Widget>[
          Positioned(
            right: 33 * scale,
            top: 18 * scale,
            width: 310 * scale,
            height: 260 * scale,
            child: Image.asset(
              'assets/shop/cart/2-632.png',
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 33 * scale,
            top: 78 * scale,
            child: Text(
              'Tip your delivery partner',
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
            top: 136 * scale,
            width: 660 * scale,
            child: Text(
              'Your kindness means a lot! 100% of your tip will\ngo directly to your delivery partner.',
              style: CartTokens.textStyle(
                size: 28,
                weight: FontWeight.w400,
                color: const Color(0xFF707B8D),
                heightPx: 38,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 33 * scale,
            top: 298 * scale,
            child: Row(
              children: <Widget>[
                _TipChip(scale: scale, label: '₹20'),
                SizedBox(width: 22 * scale),
                _TipChip(scale: scale, label: '₹30'),
                SizedBox(width: 24 * scale),
                _TipChip(scale: scale, label: '₹50'),
                SizedBox(width: 22 * scale),
                _TipChip(scale: scale, label: 'Custom', width: 282),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TipChip extends StatelessWidget {
  const _TipChip({
    required this.scale,
    required this.label,
    this.width = 210,
  });

  final double scale;
  final String label;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width * scale,
      height: 122 * scale,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(34 * scale),
        border: Border.all(color: const Color(0xFFE1E4EC), width: 2 * scale),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: CartTokens.textStyle(
          size: 42,
          weight: FontWeight.w400,
          color: CartTokens.text,
          heightPx: 54,
          scale: scale,
        ),
      ),
    );
  }
}
