import 'package:flutter/material.dart';

import 'wishlist_product_model.dart';
import '../../widgets/product_card_image_slider/product_card_image_slider.dart';

class WishlistProductCard extends StatelessWidget {
  const WishlistProductCard({
    super.key,
    required this.product,
    required this.scale,
    this.onAdd,
    this.onNotify,
  });

  final WishlistProductModel product;
  final double scale;
  final VoidCallback? onAdd;
  final VoidCallback? onNotify;

  static const double cardPhotoSize = 250;
  static const double unitSurfaceHeight = 88;
  static const double unitSurfaceWidth = 250;

  @override
  Widget build(BuildContext context) {
    final double s = scale;
    final Color nameColor =
        product.inStock ? const Color(0xFF363636) : const Color(0xFF8D8D8D);
    final Color priceColor =
        product.inStock ? const Color(0xFF363636) : const Color(0xFF8D8D8D);
    final Color unitColor =
        product.inStock ? const Color(0xFF363636) : const Color(0xFF8B8B8B);

    return SizedBox(
      width: cardPhotoSize * s,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _buildPhotoArea(s, unitColor),
          SizedBox(height: 24 * s),
          _buildPrice(s, priceColor),
          SizedBox(height: 2 * s),
          SizedBox(
            width: 270 * s,
            child: Text(
              product.name,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 26 * s,
                fontWeight: FontWeight.w500,
                height: 36 / 26,
                color: nameColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoArea(double s, Color unitColor) {
    return SizedBox(
      width: cardPhotoSize * s,
      height: (cardPhotoSize + unitSurfaceHeight) * s,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(24 * s),
            child: ProductCardImageSlider(
              images: product.imageAssetsOrPrimary,
              width: cardPhotoSize * s,
              height: cardPhotoSize * s,
              fit: BoxFit.contain,
              showDots: false,
            ),
          ),
          if (!product.inStock)
            Positioned(
              left: 0,
              top: 0,
              child: Container(
                width: 152 * s,
                height: 50 * s,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFF70768A),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24 * s),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Out of stock',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 20 * s,
                    fontWeight: FontWeight.w700,
                    height: 25.6 / 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          Positioned(
            left: 190 * s,
            top: 26 * s,
            child: SizedBox(
              width: 36 * s,
              height: 36 * s,
              child: CustomPaint(painter: _FilledHeartPainter(s)),
            ),
          ),
          Positioned(
            left: 0,
            top: cardPhotoSize * s,
            child: Container(
              width: unitSurfaceWidth * s,
              height: unitSurfaceHeight * s,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F8FC),
                border: Border.all(
                  color: const Color(0xFFE8E8EF),
                  width: 2 * s,
                ),
              ),
              padding: EdgeInsets.only(left: 24 * s),
              alignment: Alignment.centerLeft,
              child: Text(
                product.unit,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 24 * s,
                  fontWeight: FontWeight.w500,
                  height: 30.72 / 24,
                  color: unitColor,
                ),
              ),
            ),
          ),
          Positioned(
            left: 162 * s,
            top: (cardPhotoSize - 4) * s,
            child: GestureDetector(
              onTap: product.inStock ? onAdd : onNotify,
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 100 * s,
                height: 98 * s,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xFF328616),
                    width: 2 * s,
                  ),
                  borderRadius: BorderRadius.circular(22 * s),
                ),
                alignment: Alignment.center,
                child: product.inStock
                    ? CustomPaint(
                        size: Size(40 * s, 40 * s),
                        painter: _PlusPainter(s),
                      )
                    : CustomPaint(
                        size: Size(42 * s, 44 * s),
                        painter: _BellPainter(s),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrice(double s, Color priceColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: <Widget>[
        Text(
          product.price,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 36 * s,
            fontWeight: FontWeight.w700,
            height: 46.08 / 36,
            color: priceColor,
          ),
        ),
        if (product.mrp != null) ...<Widget>[
          SizedBox(width: 10 * s),
          Text(
            product.mrp!,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 24 * s,
              fontWeight: FontWeight.w400,
              height: 30.72 / 24,
              color: const Color(0xFF748095),
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      ],
    );
  }
}

class _FilledHeartPainter extends CustomPainter {
  const _FilledHeartPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint fill = Paint()..color = const Color(0xFFE8324B);
    final Paint stroke = Paint()
      ..color = const Color(0xFFE8324B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * s;
    final double cx = 18 * s;
    final double top = 4.68 * s;
    final double bottom = 31.5 * s;
    final Path path = Path();
    path.moveTo(cx, bottom);
    path.cubicTo(2.59 * s, 21 * s, 2.59 * s, 10 * s, 10.5 * s, top);
    path.cubicTo(14.5 * s, top, cx, 9 * s, cx, 9 * s);
    path.cubicTo(cx, 9 * s, 21.5 * s, top, 25.5 * s, top);
    path.cubicTo(33.41 * s, 10 * s, 33.41 * s, 21 * s, cx, bottom);
    path.close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(covariant _FilledHeartPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _PlusPainter extends CustomPainter {
  const _PlusPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint paint = Paint()
      ..color = const Color(0xFF328616)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.4 * s
      ..strokeCap = StrokeCap.round;
    final double mid = 20 * s;
    canvas.drawLine(Offset(6.67 * s, mid), Offset(33.34 * s, mid), paint);
    canvas.drawLine(Offset(mid, 6.67 * s), Offset(mid, 33.34 * s), paint);
  }

  @override
  bool shouldRepaint(covariant _PlusPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _BellPainter extends CustomPainter {
  const _BellPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint stroke = Paint()
      ..color = const Color(0xFF328616)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.4 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final double cx = 21 * s;
    final Path bell = Path();
    bell.moveTo(8.75 * s, 18 * s);
    bell.cubicTo(8.75 * s, 12 * s, 13 * s, 5.5 * s, cx, 5.5 * s);
    bell.cubicTo(29 * s, 5.5 * s, 33.25 * s, 12 * s, 33.25 * s, 18 * s);
    bell.lineTo(33.25 * s, 28 * s);
    bell.lineTo(8.75 * s, 28 * s);
    bell.close();
    canvas.drawPath(bell, stroke);
    canvas.drawLine(
      Offset(cx - 4 * s, 32 * s),
      Offset(cx + 4 * s, 32 * s),
      stroke,
    );
    final Paint ring = Paint()
      ..color = const Color(0xFF328616)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5 * s;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(cx, 33.5 * s),
        width: 10 * s,
        height: 8 * s,
      ),
      0,
      3.14159,
      false,
      ring,
    );
  }

  @override
  bool shouldRepaint(covariant _BellPainter oldDelegate) =>
      oldDelegate.scale != scale;
}
