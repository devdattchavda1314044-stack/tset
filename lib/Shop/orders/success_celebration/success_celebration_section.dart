import 'package:flutter/material.dart';

class SuccessCelebrationSection extends StatelessWidget {
  const SuccessCelebrationSection({super.key});

  static const double referenceWidth = 390.0;
  static const double referenceHeight = 224.0;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double scale = width / referenceWidth;

    return Container(
      width: double.infinity,
      height: referenceHeight * scale,
      alignment: Alignment.topCenter,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SizedBox(
            width: referenceWidth * scale,
            height: 106.0 * scale,
            child: Image.asset(
              'assets/shop/orders/success_celebration/celebration_art.png',
              width: referenceWidth * scale,
              height: 106.0 * scale,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 8.0 * scale),
          Text(
            'Order Placed\nSuccessfully!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 28.0 * scale,
              fontWeight: FontWeight.w700,
              height: 32.0 / 28.0,
              letterSpacing: -0.9 * scale,
              color: const Color(0xFF163C2C),
            ),
          ),
          SizedBox(height: 8.0 * scale),
          Text(
            "Your order is confirmed and we're\ngetting it ready for you!",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.0 * scale,
              fontWeight: FontWeight.w400,
              height: 17.0 / 12.0,
              letterSpacing: 0,
              color: const Color(0xFF68776B),
            ),
          ),
        ],
      ),
    );
  }
}
