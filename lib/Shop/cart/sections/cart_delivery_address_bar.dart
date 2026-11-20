import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';

class CartDeliveryAddressBar extends StatelessWidget {
  const CartDeliveryAddressBar({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 120 * scale,
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0x33000000),
            blurRadius: 10 * scale,
            offset: Offset(0, -8 * scale),
          ),
        ],
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 36 * scale,
            top: 22 * scale,
            child: Icon(Icons.home_rounded, color: const Color(0xFFF7D15D), size: 48 * scale),
          ),
          Positioned(
            left: 134 * scale,
            top: 22 * scale,
            child: Text(
              'Delivering to Home',
              style: CartTokens.textStyle(
                size: 30,
                weight: FontWeight.w700,
                color: CartTokens.text,
                heightPx: 38.4,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 134 * scale,
            top: 68 * scale,
            width: 770 * scale,
            child: Text(
              'B/h nature park, 130 manas shanti park, Subhashnagar Bhavnagar...',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CartTokens.textStyle(
                size: 24,
                weight: FontWeight.w400,
                color: const Color(0xFF748095),
                heightPx: 32,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            right: 36 * scale,
            top: 46 * scale,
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
