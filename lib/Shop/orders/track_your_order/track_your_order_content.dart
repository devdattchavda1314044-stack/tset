import 'package:flutter/material.dart';

class TrackYourOrderContent extends StatelessWidget {
  const TrackYourOrderContent({
    super.key,
    this.onBack,
    this.onContinueShopping,
    this.onBackToOrder,
  });

  final VoidCallback? onBack;
  final VoidCallback? onContinueShopping;
  final VoidCallback? onBackToOrder;

  static const double referenceWidth = 390.0;
  static const double referenceHeight = 800.0;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double scale = width / referenceWidth;

    return SizedBox(
      width: double.infinity,
      height: referenceHeight * scale,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: Image.asset(
              'assets/shop/orders/track_your_order/track_your_order.png',
              width: referenceWidth * scale,
              height: referenceHeight * scale,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 20.0 * scale,
            top: 2.0 * scale,
            width: 44.0 * scale,
            height: 44.0 * scale,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: onBack ?? () => Navigator.of(context).pop(),
            ),
          ),
          Positioned(
            left: 20.0 * scale,
            top: 590.0 * scale,
            width: 350.0 * scale,
            height: 44.0 * scale,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: onContinueShopping ??
                  () => Navigator.of(context).popUntil((route) => route.isFirst),
            ),
          ),
          Positioned(
            left: 20.0 * scale,
            top: 728.0 * scale,
            width: 350.0 * scale,
            height: 48.0 * scale,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: onBackToOrder ?? () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
