import 'package:flutter/material.dart';

import '../data/cart_price_math.dart';
import '../data/cart_tokens.dart';

class CartPaymentFooter extends StatelessWidget {
  const CartPaymentFooter({
    super.key,
    required this.scale,
    required this.bottomInset,
    required this.summary,
  });

  final double scale;
  final double bottomInset;
  final CartBillSummary summary;

  @override
  Widget build(BuildContext context) {
    final String amount = formatRupee(summary.itemsTotal);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SizedBox(
        height: 169 * scale,
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 22 * scale,
              top: 40 * scale,
              child: Image.asset(
                'assets/shop/cart/2-656.png',
                width: 64 * scale,
                height: 44 * scale,
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              left: 110 * scale,
              top: 50 * scale,
              child: Row(
                children: <Widget>[
                  Text(
                    'PAY USING',
                    style: CartTokens.textStyle(
                      size: 24,
                      weight: FontWeight.w400,
                      color: const Color(0xFF626262),
                      heightPx: 30.72,
                      scale: scale,
                    ),
                  ),
                  SizedBox(width: 4 * scale),
                  Icon(Icons.keyboard_arrow_down, size: 20 * scale, color: CartTokens.text),
                ],
              ),
            ),
            Positioned(
              left: 22 * scale,
              top: 100 * scale,
              child: Text(
                'BHIM UPI',
                style: CartTokens.textStyle(
                  size: 28,
                  weight: FontWeight.w400,
                  color: CartTokens.text,
                  heightPx: 35.84,
                  scale: scale,
                ),
              ),
            ),
            Positioned(
              right: 24 * scale,
              top: 22 * scale,
              child: Container(
                width: 632 * scale,
                height: 124 * scale,
                decoration: BoxDecoration(
                  color: CartTokens.green,
                  borderRadius: BorderRadius.circular(36 * scale),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20 * scale),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    children: <Widget>[
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            amount,
                            style: CartTokens.textStyle(
                              size: 32,
                              weight: FontWeight.w400,
                              color: Colors.white,
                              heightPx: 40.96,
                              scale: scale,
                            ),
                          ),
                          Text(
                            'TOTAL',
                            style: CartTokens.textStyle(
                              size: 20,
                              weight: FontWeight.w400,
                              color: Colors.white,
                              heightPx: 25.6,
                              scale: scale,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 32 * scale),
                      Text(
                        'Place Order',
                        style: CartTokens.textStyle(
                          size: 38,
                          weight: FontWeight.w400,
                          color: Colors.white,
                          heightPx: 51.2,
                          scale: scale,
                        ),
                      ),
                      SizedBox(width: 12 * scale),
                      Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 24 * scale),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
