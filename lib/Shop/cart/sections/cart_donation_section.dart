import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartDonationSection extends StatelessWidget {
  const CartDonationSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 466,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: 218 * scale,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[Color(0xFFDAF4F6), Color(0xFFBFE6F0)],
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            width: 409 * scale,
            height: 218 * scale,
            child: Image.asset(
              'assets/shop/cart/2-606.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            left: 37 * scale,
            top: 38 * scale,
            child: Text(
              'Join us at feeding india',
              style: CartTokens.textStyle(
                size: 36,
                weight: FontWeight.w800,
                color: const Color(0xFF233541),
                heightPx: 54,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 37 * scale,
            top: 102 * scale,
            width: 568 * scale,
            child: Text(
              'Together, we can fuel young minds to\ngrow, learn, and thrive',
              style: CartTokens.textStyle(
                size: 28,
                weight: FontWeight.w400,
                color: const Color(0xFF617780),
                heightPx: 42,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 33 * scale,
            top: 250 * scale,
            child: Text(
              'Donate with this order',
              style: CartTokens.textStyle(
                size: 26,
                weight: FontWeight.w400,
                color: const Color(0xFF3F4651),
                heightPx: 36,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 33 * scale,
            top: 308 * scale,
            child: Row(
              children: <Widget>[
                _Chip(scale: scale, label: '₹5'),
                SizedBox(width: 22 * scale),
                _Chip(scale: scale, label: '₹10'),
                SizedBox(width: 24 * scale),
                _Chip(scale: scale, label: '₹15', badge: '1 MEAL'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.scale,
    required this.label,
    this.badge,
  });

  final double scale;
  final String label;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210 * scale,
      height: 122 * scale,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(34 * scale),
        border: Border.all(color: const Color(0xFFE1E4EC), width: 2 * scale),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          if (badge != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 2 * scale),
              decoration: BoxDecoration(
                color: const Color(0xFFE9FFEF),
                borderRadius: BorderRadius.circular(8 * scale),
              ),
              child: Text(
                badge!,
                style: CartTokens.textStyle(
                  size: 20,
                  weight: FontWeight.w700,
                  color: CartTokens.green,
                  heightPx: 26,
                  scale: scale,
                ),
              ),
            ),
          Text(
            label,
            style: CartTokens.textStyle(
              size: 42,
              weight: FontWeight.w400,
              color: CartTokens.text,
              heightPx: 54,
              scale: scale,
            ),
          ),
        ],
      ),
    );
  }
}
