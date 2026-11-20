import 'package:flutter/material.dart';

class AddCard extends StatelessWidget {
  const AddCard({super.key, required this.scale});

  final double scale;

  static const double _barHeight = 187.59;
  static const Color _barFill = Color(0xFFFFFFFF);
  static const Color _priceYellow = Color(0xFFF9D653);
  static const Color _priceColor = Color(0xFF333333);
  static const Color _mutedColor = Color(0xFF566079);
  static const Color _greenButton = Color(0xFF2D860D);
  static const Color _buttonText = Color(0xFFFFFFFF);
  static const Color _couponEdge = Color(0xFFFFFFFF);
  static const double _buttonRadius = 23.65;

  double s(double v) => v * scale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _barFill,
        boxShadow: [
          BoxShadow(
            color: const Color(0x0F000000),
            blurRadius: s(15.77),
            offset: Offset(0, s(-5.91)),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: s(1080),
          height: s(_barHeight),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: s(31.53)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '1 unit',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: s(33.5),
                          height: 1.3,
                          color: _priceColor,
                        ),
                      ),
                      SizedBox(height: s(5)),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          _buildCouponPrice('₹109'),
                          SizedBox(width: s(9.85)),
                          Text(
                            'MRP',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: s(23.65),
                              height: 1.3,
                              color: _mutedColor,
                            ),
                          ),
                          SizedBox(width: s(10)),
                          Text(
                            '₹249',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: s(23.65),
                              color: _mutedColor,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: s(4)),
                      Text(
                        'Inclusive of all taxes',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: s(27.59),
                          height: 1.3,
                          color: _mutedColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: s(29.56)),
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: s(335.04),
                    height: s(124.16),
                    decoration: BoxDecoration(
                      color: _greenButton,
                      borderRadius: BorderRadius.circular(s(_buttonRadius)),
                    ),
                    child: Center(
                      child: Text(
                        'Add to cart',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: s(31.53),
                          color: _buttonText,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCouponPrice(String amount) {
    return SizedBox(
      height: s(53.94),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: s(9.85), vertical: s(1.97)),
            decoration: const BoxDecoration(color: _priceYellow),
            child: Text(
              amount,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontSize: s(41.39),
                height: 1.2,
                color: _priceColor,
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: CustomPaint(
              size: Size(s(4.93), s(53.61)),
              painter: _CouponEdgePainter(color: _couponEdge, isLeft: true),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: CustomPaint(
              size: Size(s(4.93), s(53.61)),
              painter: _CouponEdgePainter(color: _couponEdge, isLeft: false),
            ),
          ),
        ],
      ),
    );
  }
}

class _CouponEdgePainter extends CustomPainter {
  _CouponEdgePainter({required this.color, required this.isLeft});
  final Color color;
  final bool isLeft;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final notchRadius = size.width / 2;
    final count = (size.height / (notchRadius * 2)).floor();

    for (int i = 0; i < count; i++) {
      final cy = notchRadius + (i * notchRadius * 2);
      final cx = isLeft ? 0.0 : size.width;
      canvas.drawCircle(Offset(cx, cy), notchRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
