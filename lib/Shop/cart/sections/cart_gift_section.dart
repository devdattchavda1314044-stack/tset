import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartGiftSection extends StatelessWidget {
  const CartGiftSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 260,
      radius: 48,
      gradient: const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: <Color>[Color(0xFFFAF5D9), Color(0xFFFFE5A7)],
      ),
      border: Border.all(color: Colors.white, width: 6 * scale),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 63 * scale,
            top: 52 * scale,
            child: Image.asset(
              'assets/shop/cart/2-88.png',
              width: 136 * scale,
              height: 158 * scale,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 363 * scale,
            top: 4 * scale,
            child: Image.asset('assets/shop/cart/2-89.png', width: 40 * scale, height: 36 * scale),
          ),
          Positioned(
            left: 501 * scale,
            top: 6 * scale,
            child: Image.asset('assets/shop/cart/2-90.png', width: 44 * scale, height: 28 * scale),
          ),
          Positioned(
            left: 717 * scale,
            top: 24 * scale,
            child: Image.asset('assets/shop/cart/2-91.png', width: 40 * scale, height: 36 * scale),
          ),
          Positioned(
            left: 837 * scale,
            top: 2 * scale,
            child: Image.asset('assets/shop/cart/2-92.png', width: 58 * scale, height: 64 * scale),
          ),
          Positioned(
            left: 257 * scale,
            top: 70 * scale,
            child: Text(
              'Make this a gift!',
              style: CartTokens.textStyle(
                size: 40,
                weight: FontWeight.w800,
                color: const Color(0xFF865514),
                heightPx: 56.32,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 257 * scale,
            top: 126 * scale,
            child: Text(
              'Get your items in a special gift bag for',
              style: CartTokens.textStyle(
                size: 26,
                weight: FontWeight.w400,
                color: const Color(0xFF956624),
                heightPx: 37.12,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 257 * scale,
            top: 162 * scale,
            child: RichText(
              text: TextSpan(
                children: <InlineSpan>[
                  TextSpan(
                    text: 'just ',
                    style: CartTokens.textStyle(
                      size: 28,
                      weight: FontWeight.w400,
                      color: const Color(0xFF956624),
                      heightPx: 35.84,
                      scale: scale,
                    ),
                  ),
                  TextSpan(
                    text: '₹30',
                    style: CartTokens.textStyle(
                      size: 28,
                      weight: FontWeight.w800,
                      color: const Color(0xFF865514),
                      heightPx: 35.84,
                      scale: scale,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 829 * scale,
            top: 88 * scale,
            child: Container(
              width: 150 * scale,
              height: 88 * scale,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22 * scale),
                border: Border.all(color: CartTokens.green, width: 2 * scale),
              ),
              child: Text(
                'Select',
                style: CartTokens.textStyle(
                  size: 28,
                  weight: FontWeight.w600,
                  color: CartTokens.green,
                  heightPx: 35.84,
                  scale: scale,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
