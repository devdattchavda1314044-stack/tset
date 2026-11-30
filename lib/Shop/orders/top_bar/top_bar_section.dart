import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TopBarSection extends StatelessWidget {
  const TopBarSection({super.key});

  static const double referenceWidth = 390.0;
  static const double referenceHeight = 44.0;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double scale = width / referenceWidth;

    return Container(
      width: double.infinity,
      height: referenceHeight * scale,
      padding: EdgeInsets.symmetric(horizontal: 20.0 * scale),
      alignment: Alignment.center,
      child: SizedBox(
        width: 350.0 * scale,
        height: 29.0 * scale,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              'boooom',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 22.0 * scale,
                fontWeight: FontWeight.w700,
                height: 29.0 / 22.0,
                color: const Color(0xFF163C2C),
                letterSpacing: 0,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SvgPicture.asset(
                  'assets/shop/orders/top_bar/secure_payment.svg',
                  width: 14.0 * scale,
                  height: 14.0 * scale,
                ),
                SizedBox(width: 5.0 * scale),
                Text(
                  'ORDER CONFIRMED',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 9.0 * scale,
                    fontWeight: FontWeight.w600,
                    height: 12.0 / 9.0,
                    color: const Color(0xFF16834A),
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
