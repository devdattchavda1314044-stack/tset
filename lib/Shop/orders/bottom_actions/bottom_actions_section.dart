import 'package:flutter/material.dart';

import '../track_your_order_screen.dart';

class BottomActionsSection extends StatelessWidget {
  const BottomActionsSection({
    super.key,
    this.onTrackOrder,
    this.onContinueShopping,
  });

  final VoidCallback? onTrackOrder;
  final VoidCallback? onContinueShopping;

  static const double referenceWidth = 390.0;
  static const double referenceHeight = 126.0;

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
              'assets/shop/orders/bottom_actions/bottom_actions.png',
              width: referenceWidth * scale,
              height: referenceHeight * scale,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 20.0 * scale,
            top: 30.0 * scale,
            width: 350.0 * scale,
            height: 48.0 * scale,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: onTrackOrder ??
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const TrackYourOrderScreen(),
                      ),
                    );
                  },
            ),
          ),
          Positioned(
            left: 20.0 * scale,
            top: 82.0 * scale,
            width: 350.0 * scale,
            height: 44.0 * scale,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: onContinueShopping ??
                  () {
                    Navigator.of(context).pop();
                  },
            ),
          ),
        ],
      ),
    );
  }
}
