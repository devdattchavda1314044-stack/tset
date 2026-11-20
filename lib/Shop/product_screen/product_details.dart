import 'package:flutter/material.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.scale});

  final double scale;

  static const Color _cardFill = Color(0xFFFFFFFF);
  static const double _cardRadius = 35.47;
  static const Color _bgColor = Color(0xFFF5F5FA);

  static const Color _deliveryTimeColor = Color(0xFF566079);
  static const Color _productNameColor = Color(0xFF333333);
  static const Color _dividerColor = Color(0xFFE8E9EF);
  static const Color _stockStroke = Color(0xFF7A8091);
  static const Color _stockFill = Color(0xFF7A8091);
  static const Color _popularityBadgeFill = Color(0xFF448BFF);
  static const Color _priceYellow = Color(0xFFF9D653);
  static const Color _priceDropColor = Color(0xFF1467FF);
  static const Color _sellerDivider = Color(0xFFF0F1F5);
  static const Color _ticketNotchFill = Color(0xFFF5F5FA);
  static const Color _sellerStroke = Color(0xFFE5E8F0);
  static const Color _sellerNameColor = Color(0xFF333333);
  static const Color _mutedColor = Color(0xFF566079);
  static const Color _sellerBrandColor = Color(0xFFE30A1A);
  static const Color _replacementBg = Color(0xFFF7F8FB);
  static const Color _chevronStroke = Color(0xFF566079);
  static const Color _couponEdge = Color(0xFFFFFFFF);

  double s(double v) => v * scale;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _bgColor,
      width: s(1080),
      child: Column(
        children: [
          _buildSummaryCard(),
          SizedBox(height: s(31.53)),
          _buildReplacementCard(),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: s(1012.99),
      decoration: BoxDecoration(
        color: _cardFill,
        borderRadius: BorderRadius.circular(s(_cardRadius)),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDeliveryRow(),
                _buildProductName(),
                _buildPackSizeRow(),
                _buildPriceSection(),
                _buildPriceDropLabel(),
                _buildSellerDivider(),
                _buildSellerSection(),
              ],
            ),
          ),
          Positioned(
            left: s(-19.71),
            top: s(409.93),
            child: Container(
              width: s(39.42),
              height: s(39.42),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: _ticketNotchFill,
              ),
            ),
          ),
          Positioned(
            left: s(993.28),
            top: s(409.93),
            child: Container(
              width: s(39.42),
              height: s(39.42),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: _ticketNotchFill,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryRow() {
    return Padding(
      padding: EdgeInsets.only(left: s(33.5), top: s(35.47)),
      child: Row(
        children: [
          SizedBox(
            width: s(19.71),
            height: s(19.71),
            child: CustomPaint(
              painter: _ClockPainter(
                strokeColor: const Color(0xFF7B8191),
                strokeWidth: s(1.64),
              ),
            ),
          ),
          SizedBox(width: s(9.86)),
          Text(
            '12 mins',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
              fontSize: s(21.68),
              height: 1.3,
              color: _deliveryTimeColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductName() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), top: s(78.83 - 63.21)),
      child: SizedBox(
        width: s(957.81),
        child: Text(
          'Yellow Halloween Jack-o\'-Lantern LED\nTrick Toy - Parax',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: s(43.36),
            height: 1.3,
            color: _productNameColor,
          ),
        ),
      ),
    );
  }

  Widget _buildPackSizeRow() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), top: s(15)),
      child: Row(
        children: [
          Text(
            '1 unit',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
              fontSize: s(35.47),
              height: 1.3,
              color: _productNameColor,
            ),
          ),
          SizedBox(width: s(27.69)),
          Container(
            width: s(1.97),
            height: s(43.36),
            color: _dividerColor,
          ),
          SizedBox(width: s(27.59)),
          _buildStockIndicator(),
          SizedBox(width: s(7.88)),
          Text(
            '2 left',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: s(27.59),
              color: _mutedColor,
            ),
          ),
          SizedBox(width: s(19.71)),
          Container(
            width: s(1.97),
            height: s(43.36),
            color: _dividerColor,
          ),
          SizedBox(width: s(25.62)),
          _buildPopularityBadge(),
          SizedBox(width: s(7.88)),
          Text(
            '1k+ sold last week',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: s(29.56),
              height: 1.3,
              color: _mutedColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStockIndicator() {
    return Container(
      width: s(45.33),
      height: s(23.65),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(s(5.91)),
        border: Border.all(color: _stockStroke, width: s(1.97)),
      ),
      child: Padding(
        padding: EdgeInsets.only(left: s(3.94), top: s(1.97)),
        child: Container(
          width: s(11.82),
          height: s(15.77),
          decoration: BoxDecoration(
            color: _stockFill,
            borderRadius: BorderRadius.circular(s(1.97)),
          ),
        ),
      ),
    );
  }

  Widget _buildPopularityBadge() {
    return SizedBox(
      width: s(33.5),
      height: s(33.5),
      child: Stack(
        children: [
          Container(
            width: s(33.5),
            height: s(33.5),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: _popularityBadgeFill,
            ),
          ),
          Positioned(
            left: s(7.88),
            top: s(7.88),
            child: SizedBox(
              width: s(17.74),
              height: s(17.74),
              child: CustomPaint(
                painter: _TagPainter(
                  strokeColor: Colors.white,
                  strokeWidth: s(1.48),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSection() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), top: s(15)),
      child: Row(
        children: [
          _buildCouponPrice('₹109', s(64.94)),
          SizedBox(width: s(24.82)),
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
          SizedBox(width: s(15)),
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
    );
  }

  Widget _buildCouponPrice(String amount, double height) {
    return SizedBox(
      height: height,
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
                fontSize: s(47.3),
                height: 1.2,
                color: _productNameColor,
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: CustomPaint(
              size: Size(s(4.93), height),
              painter: _CouponEdgePainter(color: _couponEdge, isLeft: true),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: CustomPaint(
              size: Size(s(4.93), height),
              painter: _CouponEdgePainter(color: _couponEdge, isLeft: false),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceDropLabel() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), top: s(8)),
      child: Text(
        'Price Drop',
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
          fontSize: s(25.62),
          height: 1.3,
          color: _priceDropColor,
        ),
      ),
    );
  }

  Widget _buildSellerDivider() {
    return Padding(
      padding: EdgeInsets.only(top: s(35)),
      child: Container(
        width: s(1012.99),
        height: s(1.97),
        color: _sellerDivider,
      ),
    );
  }

  Widget _buildSellerSection() {
    return Padding(
      padding: EdgeInsets.only(left: s(31.53), top: s(25.62), bottom: s(31.53)),
      child: Row(
        children: [
          Container(
            width: s(100.51),
            height: s(102.48),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(s(23.65)),
              border: Border.all(color: _sellerStroke, width: s(1.97)),
            ),
            child: Center(
              child: Text(
                'Parax',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                  fontSize: s(31.53),
                  color: _sellerBrandColor,
                ),
              ),
            ),
          ),
          SizedBox(width: s(35.48)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Parax',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontSize: s(31.53),
                    height: 1.3,
                    color: _sellerNameColor,
                  ),
                ),
                Text(
                  'Explore all products',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    fontSize: s(25.62),
                    height: 1.3,
                    color: _mutedColor,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: s(25)),
            child: CustomPaint(
              size: Size(s(13.8), s(27.59)),
              painter: _RightChevronPainter(
                strokeColor: _chevronStroke,
                strokeWidth: s(3.94),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReplacementCard() {
    return Container(
      width: s(1012.99),
      height: s(130.07),
      decoration: BoxDecoration(
        color: _cardFill,
        borderRadius: BorderRadius.circular(s(_cardRadius)),
      ),
      child: Row(
        children: [
          SizedBox(width: s(21.68)),
          Container(
            width: s(84.74),
            height: s(84.74),
            decoration: BoxDecoration(
              color: _replacementBg,
              borderRadius: BorderRadius.circular(s(25.62)),
            ),
            child: Center(
              child: Image.asset(
                'assets/shop/product_screen/replacement_illustration.png',
                width: s(84.74),
                height: s(84.74),
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(width: s(33.51)),
          Expanded(
            child: Text(
              '7 days only replacement',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: s(29.56),
                height: 1.3,
                color: _productNameColor,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: s(25.62)),
            child: CustomPaint(
              size: Size(s(13.8), s(27.59)),
              painter: _RightChevronPainter(
                strokeColor: _chevronStroke,
                strokeWidth: s(3.94),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ClockPainter extends CustomPainter {
  _ClockPainter({required this.strokeColor, required this.strokeWidth});
  final Color strokeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2 - strokeWidth / 2;
    canvas.drawCircle(Offset(cx, cy), r, paint);

    canvas.drawLine(Offset(cx, cy * 0.55), Offset(cx, cy), paint);
    canvas.drawLine(Offset(cx, cy), Offset(cx + r * 0.45, cy), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TagPainter extends CustomPainter {
  _TagPainter({required this.strokeColor, required this.strokeWidth});
  final Color strokeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    final path = Path();
    path.moveTo(w * 0.55, 0);
    path.lineTo(w, 0);
    path.lineTo(w, h * 0.45);
    path.lineTo(w * 0.48, h);
    path.lineTo(0, h * 0.52);
    path.close();

    canvas.drawPath(path, paint);

    canvas.drawCircle(Offset(w * 0.75, h * 0.25), w * 0.06, paint..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RightChevronPainter extends CustomPainter {
  _RightChevronPainter({required this.strokeColor, required this.strokeWidth});
  final Color strokeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(0, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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
