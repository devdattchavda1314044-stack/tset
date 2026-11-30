import 'package:flutter/material.dart';

class CouponsSection extends StatelessWidget {
  const CouponsSection({super.key, this.onTap});

  final VoidCallback? onTap;

  static const double referenceWidth = 1080;
  static const double sectionWidth = 1014;
  static const double sectionHeight = 116;
  static const double sectionRadius = 38;
  static const double sectionLeft = 35;

  @override
  Widget build(BuildContext context) {
    final double s = MediaQuery.sizeOf(context).width / referenceWidth;

    return Container(
      width: sectionWidth * s,
      height: sectionHeight * s,
      margin: EdgeInsets.only(left: sectionLeft * s),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(sectionRadius * s),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(sectionRadius * s),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(sectionRadius * s),
          child: Stack(
            children: <Widget>[
              Positioned(
                left: 33 * s,
                top: 42 * s,
                width: 36 * s,
                height: 36 * s,
                child: CustomPaint(painter: _CouponBadgePainter(s)),
              ),
              Positioned(
                left: 79 * s,
                top: 38 * s,
                child: Text(
                  'Use Coupons',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 36 * s,
                    fontWeight: FontWeight.w800,
                    height: 51.2 / 36,
                    color: const Color(0xFF363636),
                  ),
                ),
              ),
              Positioned(
                left: 957 * s,
                top: 44 * s,
                width: 18 * s,
                height: 30 * s,
                child: CustomPaint(painter: _ChevronPainter(s)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CouponBadgePainter extends CustomPainter {
  const _CouponBadgePainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint fill = Paint()..color = const Color(0xFF2874ED);
    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, 36 * s, 36 * s),
      Radius.circular(8 * s),
    );
    canvas.drawRRect(rrect, fill);

    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: '%',
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontSize: 24 * s,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.0,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(
      canvas,
      Offset((36 * s - tp.width) / 2, (36 * s - tp.height) / 2),
    );
  }

  @override
  bool shouldRepaint(covariant _CouponBadgePainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _ChevronPainter extends CustomPainter {
  const _ChevronPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint paint = Paint()
      ..color = const Color(0xFF69778B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.4 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Path path = Path()
      ..moveTo(5 * s, 3 * s)
      ..lineTo(14 * s, 15 * s)
      ..lineTo(5 * s, 27 * s);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ChevronPainter oldDelegate) =>
      oldDelegate.scale != scale;
}
