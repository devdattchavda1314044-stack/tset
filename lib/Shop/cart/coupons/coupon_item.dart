import 'package:flutter/material.dart';

import 'coupon_model.dart';

class CouponItem extends StatelessWidget {
  const CouponItem({super.key, required this.coupon});

  final Coupon coupon;

  static const double referenceWidth = 1080;

  @override
  Widget build(BuildContext context) {
    final double s = MediaQuery.sizeOf(context).width / referenceWidth;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 28 * s, vertical: 24 * s),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(38 * s),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(top: 4 * s),
            child: CustomPaint(
              size: Size.square(36 * s),
              painter: const _CouponBadgePainter(),
            ),
          ),
          SizedBox(width: 20 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  coupon.title,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 32 * s,
                    fontWeight: FontWeight.w700,
                    height: 42 / 32,
                    color: const Color(0xFF363636),
                  ),
                ),
                SizedBox(height: 6 * s),
                Text(
                  coupon.description,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 26 * s,
                    fontWeight: FontWeight.w400,
                    height: 36 / 26,
                    color: const Color(0xFF69778B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CouponBadgePainter extends CustomPainter {
  const _CouponBadgePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width / 36;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(8 * s),
      ),
      Paint()..color = const Color(0xFF2874ED),
    );
    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: '%',
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontSize: 24 * s,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(
      canvas,
      Offset((size.width - tp.width) / 2, (size.height - tp.height) / 2),
    );
  }

  @override
  bool shouldRepaint(covariant _CouponBadgePainter oldDelegate) => false;
}
