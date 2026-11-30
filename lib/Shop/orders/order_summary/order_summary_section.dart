import 'package:flutter/material.dart';

class OrderSummarySection extends StatelessWidget {
  const OrderSummarySection({super.key});

  static const double referenceWidth = 390.0;
  static const double referenceHeight = 394.0;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double scale = width / referenceWidth;

    return SizedBox(
      width: double.infinity,
      height: referenceHeight * scale,
      child: Image.asset(
        'assets/shop/orders/order_summary/order_summary.png',
        width: referenceWidth * scale,
        height: referenceHeight * scale,
        fit: BoxFit.contain,
      ),
    );
  }
}
