import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';

class CartQuantityControl extends StatelessWidget {
  const CartQuantityControl({
    super.key,
    required this.quantity,
    required this.scale,
    required this.onIncrement,
    required this.onDecrement,
    this.width = 166,
    this.height = 88,
    this.radius = 20,
    this.plusEnabled = true,
  });

  final int quantity;
  final double scale;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final double width;
  final double height;
  final double radius;
  final bool plusEnabled;

  @override
  Widget build(BuildContext context) {
    final TextStyle mark = CartTokens.textStyle(
      size: 36,
      weight: FontWeight.w400,
      color: Colors.white,
      heightPx: 46.08,
      scale: scale,
    );
    final TextStyle qty = CartTokens.textStyle(
      size: 34,
      weight: FontWeight.w800,
      color: Colors.white,
      heightPx: 43.52,
      scale: scale,
    );
    return Container(
      width: width * scale,
      height: height * scale,
      decoration: BoxDecoration(
        color: CartTokens.green,
        borderRadius: BorderRadius.circular(radius * scale),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: GestureDetector(
              onTap: onDecrement,
              behavior: HitTestBehavior.opaque,
              child: Center(child: Text('−', style: mark)),
            ),
          ),
          Expanded(
            child: Center(child: Text('$quantity', style: qty)),
          ),
          Expanded(
            child: GestureDetector(
              onTap: plusEnabled ? onIncrement : null,
              behavior: HitTestBehavior.opaque,
              child: Center(
                child: Text(
                  '+',
                  style: mark.copyWith(
                    color: plusEnabled
                        ? Colors.white
                        : const Color(0xFFA6CE9A),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
