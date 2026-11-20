import 'package:flutter/material.dart';

class _SimilarProductData {
  const _SimilarProductData({
    required this.imageAsset,
    required this.packSize,
    required this.price,
    required this.originalPrice,
    required this.offer,
    required this.name,
    this.attributes = const [],
    this.rating,
    this.reviewCount,
    this.popularity,
    required this.deliveryTime,
    required this.stockLeft,
  });

  final String imageAsset;
  final String packSize;
  final String price;
  final String originalPrice;
  final String offer;
  final String name;
  final List<String> attributes;
  final double? rating;
  final String? reviewCount;
  final String? popularity;
  final String deliveryTime;
  final String stockLeft;
}

class SimilarProduct extends StatelessWidget {
  const SimilarProduct({super.key, required this.scale});

  final double scale;

  static const Color _sectionFill = Color(0xFFFFFFFF);
  static const double _sectionRadius = 35.47;
  static const double _sectionPadH = 33.5;
  static const double _innerPadH = 31.53;
  static const double _innerPadTop = 49.27;
  static const double _rowGap = 34.49;
  static const double _sectionGap = 49.27;

  static const double _mediaHeight = 335.04;
  static const double _mediaRadius = 23.65;

  static const Color _packSizeSurface = Color(0xFFF7F8FB);
  static const Color _addButtonFill = Color(0xFFFFFFFF);
  static const Color _addButtonStroke = Color(0xFF28850B);
  static const Color _addButtonText = Color(0xFF28850B);
  static const double _addButtonRadius = 23.65;

  static const Color _priceYellow = Color(0xFFF9D653);
  static const Color _priceColor = Color(0xFF333333);
  static const Color _mutedColor = Color(0xFF566079);
  static const Color _offerColor = Color(0xFF1467FF);
  static const Color _nameColor = Color(0xFF333333);
  static const Color _attrBg = Color(0xFFFBF6E7);
  static const Color _attrStroke = Color(0xFFECE5D0);
  static const Color _attrText = Color(0xFF624C09);
  static const Color _starFilled = Color(0xFFFFCC39);
  static const Color _starStroke = Color(0xFFF7C331);
  static const Color _popularityBadge = Color(0xFF448BFF);
  static const Color _clockStroke = Color(0xFF7B8191);
  static const Color _stockStroke = Color(0xFF7A8091);
  static const Color _couponEdge = Color(0xFFFFFFFF);

  static const Color _favoriteFill = Color(0xFFFFFFFF);
  static const Color _activeDotFill = Color(0xFF56616B);
  static const Color _inactiveDotFill = Color(0xFFBCBDBE);
  static const double _inactiveDotOpacity = 0.5647;

  static const List<_SimilarProductData> _products = [
    _SimilarProductData(
      imageAsset: 'assets/shop/product_screen/similar_product_1.png',
      packSize: '1 pc',
      price: '₹89',
      originalPrice: '₹199',
      offer: 'Price Drop',
      name: 'Halloween Shape\nLED Light Trick\nToy (Warm White)\n- Parax',
      attributes: ['5.9" x 5.5" x 5.5"'],
      rating: 4.0,
      reviewCount: '20',
      popularity: '1k+ sold last week',
      deliveryTime: '12 mins',
      stockLeft: '1 left',
    ),
    _SimilarProductData(
      imageAsset: 'assets/shop/product_screen/similar_product_2.png',
      packSize: '1 pc',
      price: '₹109',
      originalPrice: '₹399',
      offer: 'Price Drop',
      name: 'Halloween Hand\nShape Trick Toy\n(Warm White) -\nParax',
      attributes: ['4.7" x 4.7" x 6.3"'],
      popularity: '1k+ sold last week',
      deliveryTime: '12 mins',
      stockLeft: '2 left',
    ),
    _SimilarProductData(
      imageAsset: 'assets/shop/product_screen/similar_product_3.png',
      packSize: '1 pc',
      price: '₹89',
      originalPrice: '₹399',
      offer: 'Price Drop',
      name: 'Halloween Shaped\nLED Trick Toy\n(Orange & Black) -\nParax',
      attributes: ['Artificial', '2" x 0.8" x 4"'],
      deliveryTime: '12 mins',
      stockLeft: '2 left',
    ),
    _SimilarProductData(
      imageAsset: 'assets/shop/product_screen/similar_product_4.png',
      packSize: '1 pc',
      price: '₹109',
      originalPrice: '₹299',
      offer: 'Price Drop',
      name: 'Halloween Theme\nPumpkin LED',
      deliveryTime: '',
      stockLeft: '',
    ),
    _SimilarProductData(
      imageAsset: 'assets/shop/product_screen/similar_product_5.png',
      packSize: '10 Bulbs',
      price: '₹229',
      originalPrice: '₹599',
      offer: '₹370 OFF',
      name: 'Warm White 3.5 m\nLantern Shape',
      deliveryTime: '',
      stockLeft: '',
    ),
    _SimilarProductData(
      imageAsset: 'assets/shop/product_screen/similar_product_6.png',
      packSize: '2 pc',
      price: '₹109',
      originalPrice: '₹399',
      offer: 'Price Drop',
      name: 'Halloween Spider\nTrick Toy (Black) -',
      deliveryTime: '',
      stockLeft: '',
    ),
  ];

  double s(double v) => v * scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: s(_sectionPadH)),
      child: Container(
        decoration: BoxDecoration(
          color: _sectionFill,
          borderRadius: BorderRadius.circular(s(_sectionRadius)),
        ),
        clipBehavior: Clip.hardEdge,
        padding: EdgeInsets.fromLTRB(
          s(_innerPadH),
          s(_innerPadTop),
          s(_innerPadH),
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Similar products',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontSize: s(41.39),
                height: 1.25,
                color: _priceColor,
              ),
            ),
            SizedBox(height: s(_sectionGap)),
            _buildRow(_products.sublist(0, 3)),
            SizedBox(height: s(_sectionGap)),
            _buildRow(_products.sublist(3, 6)),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(List<_SimilarProductData> cards) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < cards.length; i++) ...[
          if (i > 0) SizedBox(width: s(_rowGap)),
          Expanded(child: _buildCard(cards[i])),
        ],
      ],
    );
  }

  Widget _buildCard(_SimilarProductData product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildMedia(product),
        _buildDetails(product),
      ],
    );
  }

  Widget _buildMedia(_SimilarProductData product) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(s(_mediaRadius)),
      child: SizedBox(
        height: s(_mediaHeight),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              product.imageAsset,
              fit: BoxFit.cover,
            ),
            Positioned(
              left: s(236.5),
              top: s(25.62),
              child: Icon(
                Icons.favorite,
                size: s(29.56),
                color: _favoriteFill,
              ),
            ),
            Positioned(
              left: s(17.74),
              top: s(291.68),
              child: Row(
                children: [
                  Container(
                    width: s(23.65),
                    height: s(23.65),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _activeDotFill,
                      border: Border.all(
                        color: const Color(0xFFDCE2E8),
                        width: s(2.96),
                      ),
                    ),
                  ),
                  for (int d = 0; d < 3; d++) ...[
                    SizedBox(width: s(9.85)),
                    Container(
                      width: s(13.8),
                      height: s(13.8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _inactiveDotFill.withValues(alpha: _inactiveDotOpacity),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetails(_SimilarProductData product) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: s(86.72),
                  decoration: BoxDecoration(
                    color: _packSizeSurface,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(s(_mediaRadius)),
                      bottomRight: Radius.circular(s(_mediaRadius)),
                    ),
                  ),
                  padding: EdgeInsets.only(left: s(19.71), top: s(29.56)),
                  alignment: Alignment.topLeft,
                  child: Text(
                    product.packSize,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      fontSize: s(25.62),
                      height: 1.3,
                      color: _priceColor,
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: s(-15.77),
                  child: Container(
                    width: s(137.96),
                    height: s(112.34),
                    decoration: BoxDecoration(
                      color: _addButtonFill,
                      borderRadius: BorderRadius.circular(s(_addButtonRadius)),
                      border: Border.all(
                        color: _addButtonStroke,
                        width: s(1.97),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'ADD',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: s(29.56),
                          color: _addButtonText,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: s(23.62)),
            _buildCardPrice(product),
            SizedBox(height: s(8)),
            Text(
              product.offer,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: s(25.62),
                height: 1.3,
                color: _offerColor,
              ),
            ),
            SizedBox(height: s(4)),
            Text(
              product.name,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: s(30.74),
                height: 1.4,
                color: _nameColor,
              ),
            ),
            if (product.attributes.isNotEmpty) ...[
              SizedBox(height: s(15)),
              ...product.attributes.map((attr) => Padding(
                    padding: EdgeInsets.only(bottom: s(9.85)),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: s(9.85),
                        vertical: s(3.94),
                      ),
                      decoration: BoxDecoration(
                        color: _attrBg,
                        borderRadius: BorderRadius.circular(s(7.88)),
                        border: Border.all(
                          color: _attrStroke,
                          width: s(1.38),
                        ),
                      ),
                      child: Text(
                        attr,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: s(29.56),
                          color: _attrText,
                        ),
                      ),
                    ),
                  )),
            ],
            if (product.rating != null) ...[
              SizedBox(height: s(10)),
              _buildRating(product),
            ],
            if (product.popularity != null) ...[
              SizedBox(height: s(12)),
              _buildPopularity(product.popularity!),
            ],
            if (product.deliveryTime.isNotEmpty) ...[
              SizedBox(height: s(12)),
              _buildDeliveryAvailability(product),
            ],
            SizedBox(height: s(10)),
          ],
        ),
      ],
    );
  }

  Widget _buildCardPrice(_SimilarProductData product) {
    return Row(
      children: [
        SizedBox(
          height: s(60.94),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: s(9.85),
                  vertical: s(1.97),
                ),
                decoration: const BoxDecoration(color: _priceYellow),
                child: Text(
                  product.price,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    fontSize: s(47.3),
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
                  size: Size(s(4.93), s(60.7)),
                  painter: _CouponEdgePainter(color: _couponEdge, isLeft: true),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                child: CustomPaint(
                  size: Size(s(4.93), s(60.7)),
                  painter: _CouponEdgePainter(color: _couponEdge, isLeft: false),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: s(9.85)),
        Text(
          product.originalPrice,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: s(23.65),
            color: _mutedColor,
            decoration: TextDecoration.lineThrough,
          ),
        ),
      ],
    );
  }

  Widget _buildRating(_SimilarProductData product) {
    final filledStars = product.rating!.floor();
    return Row(
      children: [
        for (int i = 0; i < 5; i++) ...[
          if (i > 0) SizedBox(width: s(3.94)),
          Icon(
            i < filledStars ? Icons.star : Icons.star_border,
            size: s(27.59),
            color: i < filledStars ? _starFilled : _starStroke,
          ),
        ],
        SizedBox(width: s(3.94)),
        Text(
          product.reviewCount ?? '',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: s(23.65),
            color: _mutedColor,
          ),
        ),
      ],
    );
  }

  Widget _buildPopularity(String text) {
    return Row(
      children: [
        Container(
          width: s(27.59),
          height: s(27.59),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: _popularityBadge,
          ),
          child: Center(
            child: CustomPaint(
              size: Size(s(15.77), s(15.77)),
              painter: _TagIconPainter(
                strokeColor: Colors.white,
                strokeWidth: s(1.31),
              ),
            ),
          ),
        ),
        SizedBox(width: s(3.94)),
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: s(27.59),
              height: 1.3,
              color: _mutedColor,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryAvailability(_SimilarProductData product) {
    return Row(
      children: [
        SizedBox(
          width: s(19.71),
          height: s(19.71),
          child: CustomPaint(
            painter: _SmallClockPainter(
              strokeColor: _clockStroke,
              strokeWidth: s(1.64),
            ),
          ),
        ),
        SizedBox(width: s(3.94)),
        Text(
          product.deliveryTime,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: s(19.71),
            height: 1.3,
            color: _mutedColor,
          ),
        ),
        if (product.stockLeft.isNotEmpty) ...[
          SizedBox(width: s(15)),
          Container(
            width: s(37.45),
            height: s(19.71),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(s(3.94)),
              border: Border.all(color: _stockStroke, width: s(1.97)),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: s(3.94), top: s(1.97)),
              child: Container(
                width: s(9.85),
                height: s(13.8),
                decoration: BoxDecoration(
                  color: _stockStroke,
                  borderRadius: BorderRadius.circular(s(1.97)),
                ),
              ),
            ),
          ),
          SizedBox(width: s(7.88)),
          Text(
            product.stockLeft,
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: s(21.68),
              height: 1.3,
              color: _mutedColor,
            ),
          ),
        ],
      ],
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
    final r = size.width / 2;
    final count = (size.height / (r * 2)).floor();
    for (int i = 0; i < count; i++) {
      final cy = r + (i * r * 2);
      final cx = isLeft ? 0.0 : size.width;
      canvas.drawCircle(Offset(cx, cy), r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TagIconPainter extends CustomPainter {
  _TagIconPainter({required this.strokeColor, required this.strokeWidth});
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
    canvas.drawCircle(
      Offset(w * 0.75, h * 0.25),
      w * 0.06,
      paint..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SmallClockPainter extends CustomPainter {
  _SmallClockPainter({required this.strokeColor, required this.strokeWidth});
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
