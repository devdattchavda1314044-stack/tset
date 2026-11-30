import 'package:flutter/material.dart';

import 'recommendation_product_model.dart';
import '../../widgets/product_card_image_slider/product_card_image_slider.dart';

class RecommendationProductCard extends StatelessWidget {
  const RecommendationProductCard({
    super.key,
    required this.product,
    required this.scale,
    this.onAdd,
    this.onSeeMore,
  });

  final RecommendationProductModel product;
  final double scale;
  final VoidCallback? onAdd;
  final VoidCallback? onSeeMore;

  static const double cardWidth = 306;
  static const double photoWidth = 292;
  static const double photoHeight = 330;

  @override
  Widget build(BuildContext context) {
    final double s = scale;
    return SizedBox(
      width: cardWidth * s,
      height: _cardHeight * s,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          _positioned(_buildPhotoArea(s), 0, 0, 292, 406, s),
          _positioned(_buildPrice(s), 0, 436, 306, 52, s),
          if (product.discount != null)
            _positioned(_buildDiscount(s), 0, 488, 306, 31, s),
          _positioned(
            _buildName(s),
            0,
            _nameTop,
            306,
            _nameHeight,
            s,
          ),
          if (product.attributes.isNotEmpty)
            _positioned(_buildAttributes(s), 0, _attributesTop, 306, 48, s),
          if (product.ratingCount != null)
            _positioned(_buildRating(s), 0, _ratingTop, 306, 30, s),
          if (product.soldLabel != null)
            _positioned(_buildSoldLabel(s), 0, 760, 306, 36, s),
          if (product.stockLabel != null)
            _positioned(_buildStockLabel(s), 0, _stockTop, 306, 31, s),
          if (product.seeMoreLabel != null)
            _positioned(_buildSeeMore(s), 0, _seeMoreTop, 306, 48, s),
        ],
      ),
    );
  }

  Widget _positioned(
    Widget child,
    double left,
    double top,
    double width,
    double height,
    double s,
  ) {
    return Positioned(
      left: left * s,
      top: top * s,
      width: width * s,
      height: height * s,
      child: child,
    );
  }

  double get _cardHeight {
    switch (product.id) {
      case 'rec-amul-chocominis':
        return 706;
      case 'rec-rose-petals':
        return 642;
      case 'rec-birthday-card':
        return 856;
      case 'rec-denver-hamilton':
        return 770;
      case 'rec-paperpep-bag':
        return 798;
      case 'rec-galaxy-lamp':
        return 912;
      default:
        return 706;
    }
  }

  double get _nameTop => product.id == 'rec-amul-chocominis' ? 486 : 524;

  double get _nameHeight {
    switch (product.id) {
      case 'rec-birthday-card':
      case 'rec-paperpep-bag':
      case 'rec-galaxy-lamp':
        return 114;
      default:
        return 76;
    }
  }

  double get _attributesTop {
    switch (product.id) {
      case 'rec-birthday-card':
      case 'rec-galaxy-lamp':
        return 652;
      case 'rec-denver-hamilton':
        return 612;
      default:
        return 0;
    }
  }

  double get _ratingTop {
    switch (product.id) {
      case 'rec-amul-chocominis':
        return 558;
      case 'rec-birthday-card':
      case 'rec-galaxy-lamp':
        return 718;
      case 'rec-denver-hamilton':
        return 678;
      case 'rec-paperpep-bag':
        return 654;
      default:
        return 0;
    }
  }

  double get _stockTop {
    switch (product.id) {
      case 'rec-amul-chocominis':
        return 606;
      case 'rec-birthday-card':
        return 764;
      case 'rec-paperpep-bag':
        return 700;
      case 'rec-galaxy-lamp':
        return 814;
      default:
        return 0;
    }
  }

  double get _seeMoreTop {
    switch (product.id) {
      case 'rec-amul-chocominis':
        return 656;
      case 'rec-rose-petals':
        return 592;
      case 'rec-birthday-card':
        return 806;
      case 'rec-denver-hamilton':
        return 720;
      case 'rec-paperpep-bag':
        return 748;
      case 'rec-galaxy-lamp':
        return 862;
      default:
        return 0;
    }
  }

  Widget _buildPhotoArea(double s) {
    return SizedBox(
      width: photoWidth * s,
      height: (photoHeight + 76) * s,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(24 * s),
            child: ProductCardImageSlider(
              images: product.imageAssetsOrPrimary,
              width: photoWidth * s,
              height: photoHeight * s,
              fit: BoxFit.contain,
              showDots: false,
            ),
          ),
          if (product.badge != null)
            Positioned(
              left: 0,
              top: 0,
              child: Container(
                height: 48 * s,
                padding: EdgeInsets.symmetric(horizontal: 16 * s),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4D6),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24 * s),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  product.badge!,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 20 * s,
                    fontWeight: FontWeight.w700,
                    height: 25.6 / 20,
                    color: const Color(0xFF94601C),
                  ),
                ),
              ),
            ),
          Positioned(
            left: 232 * s,
            top: 28 * s,
            child: SizedBox(
              width: 34 * s,
              height: 34 * s,
              child: CustomPaint(painter: _HeartPainter(s)),
            ),
          ),
          Positioned(
            left: 0,
            top: photoHeight * s,
            child: Container(
              width: photoWidth * s,
              height: 76 * s,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F8FC),
                border: Border.all(
                  color: const Color(0xFFE4E5ED),
                  width: 2 * s,
                ),
              ),
              padding: EdgeInsets.only(left: 22 * s),
              alignment: Alignment.centerLeft,
              child: Text(
                product.unit,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 24 * s,
                  fontWeight: FontWeight.w600,
                  height: 30.72 / 24,
                  color: const Color(0xFF363636),
                ),
              ),
            ),
          ),
          Positioned(
            left: 166 * s,
            top: 302 * s,
            child: GestureDetector(
              onTap: onAdd,
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 138 * s,
                height: 112 * s,
                alignment: Alignment.center,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFF328616),
                    width: 2 * s,
                  ),
                  borderRadius: BorderRadius.circular(22 * s),
                ),
                child: Text(
                  'ADD',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 26 * s,
                    fontWeight: FontWeight.w700,
                    height: 33.28 / 26,
                    color: const Color(0xFF328616),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrice(double s) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: <Widget>[
        Text(
          product.price,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 40 * s,
            fontWeight: FontWeight.w700,
            height: 51.2 / 40,
            color: const Color(0xFF363636),
          ),
        ),
        if (product.mrp != null) ...<Widget>[
          SizedBox(width: 6 * s),
          Text(
            product.mrp!,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 24 * s,
              fontWeight: FontWeight.w400,
              height: 30.72 / 24,
              color: const Color(0xFF737D91),
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDiscount(double s) {
    return Text(
      product.discount!,
      style: TextStyle(
        fontFamily: 'Montserrat',
        fontSize: 24 * s,
        fontWeight: FontWeight.w700,
        height: 30.72 / 24,
        color: const Color(0xFF2874ED),
      ),
    );
  }

  Widget _buildName(double s) {
    return SizedBox(
      width: cardWidth * s,
      child: Text(
        product.name,
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontSize: 27 * s,
          fontWeight: FontWeight.w500,
          height: 38 / 27,
          color: const Color(0xFF363636),
        ),
      ),
    );
  }

  Widget _buildAttributes(double s) {
    return Wrap(
      spacing: 12 * s,
      runSpacing: 6 * s,
      children: product.attributes.map((String attr) {
        return Container(
          height: 48 * s,
          padding: EdgeInsets.symmetric(horizontal: 10 * s),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFFFBF7E8),
            border: Border.all(
              color: const Color(0xFFEEE6CE),
              width: 2 * s,
            ),
            borderRadius: BorderRadius.circular(8 * s),
          ),
          alignment: Alignment.center,
          child: Text(
            attr,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 29 * s,
              fontWeight: FontWeight.w600,
              height: 37.12 / 29,
              color: const Color(0xFF70591C),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRating(double s) {
    final int fullStars = 4;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < fullStars; i++)
          Padding(
            padding: EdgeInsets.only(right: 3 * s),
            child: Icon(Icons.star, size: 30 * s, color: const Color(0xFFF7C63C)),
          ),
        Padding(
          padding: EdgeInsets.only(right: 4 * s),
          child: Icon(Icons.star, size: 30 * s, color: const Color(0xFFFFF3C4)),
        ),
        Text(
          product.ratingCount!,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 24 * s,
            fontWeight: FontWeight.w400,
            height: 30.72 / 24,
            color: const Color(0xFF737D91),
          ),
        ),
      ],
    );
  }

  Widget _buildSoldLabel(double s) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(Icons.verified, size: 26 * s, color: const Color(0xFF4389FF)),
        SizedBox(width: 6 * s),
        Text(
          product.soldLabel!,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 28 * s,
            fontWeight: FontWeight.w500,
            height: 35.84 / 28,
            color: const Color(0xFF677389),
          ),
        ),
      ],
    );
  }

  Widget _buildStockLabel(double s) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        CustomPaint(
          size: Size(40 * s, 24 * s),
          painter: _StockIconPainter(s),
        ),
        SizedBox(width: 4 * s),
        Text(
          product.stockLabel!,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 24 * s,
            fontWeight: FontWeight.w700,
            height: 30.72 / 24,
            color: const Color(0xFF69768A),
          ),
        ),
      ],
    );
  }

  Widget _buildSeeMore(double s) {
    return GestureDetector(
      onTap: onSeeMore,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 48 * s,
        padding: EdgeInsets.symmetric(horizontal: 12 * s),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFFEAFFEF),
          border: Border.all(
            color: const Color(0xFFCBEED4),
            width: 2 * s,
          ),
          borderRadius: BorderRadius.circular(10 * s),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              product.seeMoreLabel!,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 19 * s,
                fontWeight: FontWeight.w500,
                height: 24.32 / 19,
                color: const Color(0xFF4F5C6B),
              ),
            ),
            SizedBox(width: 6 * s),
            CustomPaint(
              size: Size(12 * s, 16 * s),
              painter: _ChevronPainter(s),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeartPainter extends CustomPainter {
  const _HeartPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint fill = Paint()..color = Colors.white;
    final Paint stroke = Paint()
      ..color = const Color(0xFFBFC2C5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.6 * s;
    final Path path = Path();
    final double cx = 17 * s;
    final double top = 4.42 * s;
    final double bottom = 29.75 * s;
    path.moveTo(cx, bottom);
    path.cubicTo(
      2.45 * s, 20 * s,
      2.45 * s, 10 * s,
      10 * s, top,
    );
    path.cubicTo(
      14 * s, top,
      cx, 8 * s,
      cx, 8 * s,
    );
    path.cubicTo(
      cx, 8 * s,
      20 * s, top,
      24 * s, top,
    );
    path.cubicTo(
      31.56 * s, 10 * s,
      31.56 * s, 20 * s,
      cx, bottom,
    );
    path.close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(covariant _HeartPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _StockIconPainter extends CustomPainter {
  const _StockIconPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint stroke = Paint()
      ..color = const Color(0xFF7B8192)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3 * s
      ..strokeCap = StrokeCap.round;
    final Paint fill = Paint()..color = const Color(0xFF7B8192);
    canvas.drawRRect(
      RRect.fromLTRBR(
        1.67 * s, 5 * s, 38.34 * s, 19 * s, Radius.circular(7 * s),
      ),
      stroke,
    );
    canvas.drawCircle(Offset(5 * s + 5 * s, 7 * s + 5 * s), 5 * s, fill);
  }

  @override
  bool shouldRepaint(covariant _StockIconPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _ChevronPainter extends CustomPainter {
  const _ChevronPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint paint = Paint()
      ..color = const Color(0xFF4F5C6B)
      ..style = PaintingStyle.fill;
    final Path path = Path()
      ..moveTo(3.5 * s, 1.33 * s)
      ..lineTo(8.5 * s, 8 * s)
      ..lineTo(3.5 * s, 14.66 * s)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ChevronPainter oldDelegate) =>
      oldDelegate.scale != scale;
}
