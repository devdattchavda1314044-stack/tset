import 'package:flutter/material.dart';

import '../data/cart_price_math.dart';
import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartBillSection extends StatelessWidget {
  const CartBillSection({
    super.key,
    required this.scale,
    required this.summary,
  });

  final double scale;
  final CartBillSummary summary;

  @override
  Widget build(BuildContext context) {
    final String items = formatRupee(summary.itemsTotal);
    final String mrp = formatRupee(summary.itemsMrp);
    final String saved = formatRupee(summary.itemSavings);
    return CartSectionCard(
      scale: scale,
      height: 586,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 36 * scale,
            child: Text(
              'Bill details',
              style: CartTokens.textStyle(
                size: 36,
                weight: FontWeight.w800,
                color: CartTokens.text,
                heightPx: 51.2,
                scale: scale,
              ),
            ),
          ),
          _line(
            top: 114,
            label: 'Items total',
            trailing: '$mrp  $items',
          ),
          if (summary.itemSavings > 0)
            Positioned(
              left: 239 * scale,
              top: 114 * scale,
              child: Container(
                height: 40 * scale,
                padding: EdgeInsets.symmetric(horizontal: 10 * scale),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFEDF4FF),
                  borderRadius: BorderRadius.circular(10 * scale),
                ),
                child: Text(
                  'Saved $saved',
                  style: CartTokens.textStyle(
                    size: 20,
                    weight: FontWeight.w600,
                    color: const Color(0xFF5D96F5),
                    heightPx: 25.6,
                    scale: scale,
                  ),
                ),
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            top: 314 * scale,
            child: Container(height: 2 * scale, color: const Color(0xFFF0F0F3)),
          ),
          Positioned(
            left: 33 * scale,
            top: 354 * scale,
            child: Text(
              'Grand total',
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
            right: 33 * scale,
            top: 356 * scale,
            child: Text(
              items,
              style: CartTokens.textStyle(
                size: 32,
                weight: FontWeight.w700,
                color: CartTokens.text,
                heightPx: 40.96,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 142 * scale,
            child: Container(
              color: const Color(0xFFEDF3FF),
              padding: EdgeInsets.symmetric(horizontal: 33 * scale, vertical: 30 * scale),
              child: Row(
                children: <Widget>[
                  Text(
                    'Your total savings',
                    style: CartTokens.textStyle(
                      size: 30,
                      weight: FontWeight.w600,
                      color: const Color(0xFF5590ED),
                      heightPx: 38.4,
                      scale: scale,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    saved,
                    style: CartTokens.textStyle(
                      size: 30,
                      weight: FontWeight.w600,
                      color: const Color(0xFF5590ED),
                      heightPx: 38.4,
                      scale: scale,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _line({required double top, required String label, required String trailing}) {
    return Positioned(
      left: 33 * scale,
      top: top * scale,
      right: 33 * scale,
      child: Row(
        children: <Widget>[
          Icon(Icons.receipt_long_outlined, size: 28 * scale, color: CartTokens.text),
          SizedBox(width: 12 * scale),
          Text(
            label,
            style: CartTokens.textStyle(
              size: 28,
              weight: FontWeight.w400,
              color: CartTokens.text,
              heightPx: 35.84,
              scale: scale,
            ),
          ),
          const Spacer(),
          Text(
            trailing,
            style: CartTokens.textStyle(
              size: 26,
              weight: FontWeight.w500,
              color: CartTokens.text,
              heightPx: 33.28,
              scale: scale,
            ),
          ),
        ],
      ),
    );
  }
}
