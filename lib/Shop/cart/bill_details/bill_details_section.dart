import 'package:flutter/material.dart';

class BillDetailsSection extends StatelessWidget {
  const BillDetailsSection({
    super.key,
    this.itemsMrp = 2400,
    this.itemsTotal = 1448,
    this.handlingCharge = 11,
    this.surgeCharge = 0,
    this.savedOnItems = 952,
    this.savedOnSurge = 30,
    this.totalSavings = 987,
  });

  final int itemsMrp;
  final int itemsTotal;
  final int handlingCharge;
  final int surgeCharge;
  final int savedOnItems;
  final int savedOnSurge;
  final int totalSavings;

  static const double referenceWidth = 1080;
  static const double sectionWidth = 1014;
  static const double sectionHeight = 586;
  static const double sectionRadius = 40;
  static const double sectionLeft = 35;

  int get grandTotal => itemsTotal + handlingCharge + surgeCharge;

  @override
  Widget build(BuildContext context) {
    final double s = MediaQuery.sizeOf(context).width / referenceWidth;

    return Container(
      width: sectionWidth * s,
      height: sectionHeight * s,
      margin: EdgeInsets.only(left: sectionLeft * s),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(sectionRadius * s),
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * s,
            top: 36 * s,
            child: Text(
              'Bill details',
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
            left: 33 * s,
            top: 116 * s,
            width: 32 * s,
            height: 34 * s,
            child: CustomPaint(painter: _ReceiptIconPainter(s)),
          ),
          Positioned(
            left: 75 * s,
            top: 114 * s,
            child: Text(
              'Items total',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 28 * s,
                fontWeight: FontWeight.w400,
                height: 35.84 / 28,
                color: const Color(0xFF363636),
              ),
            ),
          ),
          Positioned(
            left: 239 * s,
            top: 114 * s,
            width: 138 * s,
            height: 40 * s,
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFEDF4FF),
                borderRadius: BorderRadius.circular(10 * s),
              ),
              child: Text(
                'Saved \u20b9$savedOnItems',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 20 * s,
                  fontWeight: FontWeight.w600,
                  height: 25.6 / 20,
                  color: const Color(0xFF5D96F5),
                ),
              ),
            ),
          ),
          Positioned(
            right: (1014 - (797 + 92)) * s,
            top: 118 * s,
            child: Text(
              '\u20b9${_format(itemsMrp)}',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 26 * s,
                fontWeight: FontWeight.w500,
                height: 33.28 / 26,
                color: const Color(0xFF6A758A),
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ),
          Positioned(
            right: (1014 - (897 + 87)) * s,
            top: 118 * s,
            child: Text(
              '\u20b9${_format(itemsTotal)}',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 26 * s,
                fontWeight: FontWeight.w500,
                height: 33.28 / 26,
                color: const Color(0xFF363636),
              ),
            ),
          ),
          Positioned(
            left: 33 * s,
            top: 180 * s,
            width: 32 * s,
            height: 36 * s,
            child: CustomPaint(painter: _HandlingBagPainter(s)),
          ),
          Positioned(
            left: 75 * s,
            top: 180 * s,
            child: Text(
              'Handling charge',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 28 * s,
                fontWeight: FontWeight.w400,
                height: 35.84 / 28,
                color: const Color(0xFF363636),
              ),
            ),
          ),
          Positioned(
            left: 75 * s,
            top: 220 * s,
            width: 236 * s,
            height: 2 * s,
            child: CustomPaint(painter: _DottedLinePainter(s)),
          ),
          Positioned(
            right: (1014 - (947 + 39)) * s,
            top: 184 * s,
            child: Text(
              '\u20b9$handlingCharge',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 26 * s,
                fontWeight: FontWeight.w500,
                height: 33.28 / 26,
                color: const Color(0xFF363636),
              ),
            ),
          ),
          Positioned(
            left: 33 * s,
            top: 250 * s,
            width: 32 * s,
            height: 32 * s,
            child: CustomPaint(painter: _SurgeIconPainter(s)),
          ),
          Positioned(
            left: 75 * s,
            top: 246 * s,
            child: Text(
              'High demand surge charge',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 28 * s,
                fontWeight: FontWeight.w400,
                height: 35.84 / 28,
                color: const Color(0xFF363636),
              ),
            ),
          ),
          Positioned(
            left: 75 * s,
            top: 286 * s,
            width: 388 * s,
            height: 2 * s,
            child: CustomPaint(painter: _DottedLinePainter(s)),
          ),
          Positioned(
            right: (1014 - (853 + 51)) * s,
            top: 252 * s,
            child: Text(
              '\u20b930',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 26 * s,
                fontWeight: FontWeight.w500,
                height: 33.28 / 26,
                color: const Color(0xFF6A758A),
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ),
          Positioned(
            right: (1014 - (913 + 71)) * s,
            top: 250 * s,
            child: Text(
              'FREE',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 26 * s,
                fontWeight: FontWeight.w500,
                height: 33.28 / 26,
                color: const Color(0xFF2874ED),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 314 * s,
            width: sectionWidth * s,
            height: 2 * s,
            child: const ColoredBox(color: Color(0xFFF0F0F3)),
          ),
          Positioned(
            left: 33 * s,
            top: 354 * s,
            child: Text(
              'Grand total',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 34 * s,
                fontWeight: FontWeight.w700,
                height: 43.52 / 34,
                color: const Color(0xFF363636),
              ),
            ),
          ),
          Positioned(
            left: 33 * s,
            top: 402 * s,
            width: 200 * s,
            height: 2 * s,
            child: CustomPaint(painter: _DottedLinePainter(s)),
          ),
          Positioned(
            right: (1014 - (875 + 106)) * s,
            top: 356 * s,
            child: Text(
              '\u20b9${_format(grandTotal)}',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 32 * s,
                fontWeight: FontWeight.w700,
                height: 40.96 / 32,
                color: const Color(0xFF363636),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 444 * s,
            width: sectionWidth * s,
            height: 142 * s,
            child: const ColoredBox(color: Color(0xFFEDF3FF)),
          ),
          Positioned(
            left: 0,
            top: 434 * s,
            width: sectionWidth * s,
            height: 14 * s,
            child: CustomPaint(painter: _PerforationPainter(s)),
          ),
          Positioned(
            left: 33 * s,
            top: 484 * s,
            child: Text(
              'Your total savings',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 30 * s,
                fontWeight: FontWeight.w600,
                height: 38.4 / 30,
                color: const Color(0xFF5590ED),
              ),
            ),
          ),
          Positioned(
            right: (1014 - (911 + 79)) * s,
            top: 484 * s,
            child: Text(
              '\u20b9${_format(totalSavings)}',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 30 * s,
                fontWeight: FontWeight.w600,
                height: 38.4 / 30,
                color: const Color(0xFF5590ED),
              ),
            ),
          ),
          Positioned(
            left: 33 * s,
            top: 526 * s,
            child: Text(
              'Includes \u20b9$savedOnSurge savings on surge charge',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 24 * s,
                fontWeight: FontWeight.w400,
                height: 30.72 / 24,
                color: const Color(0xFF363636),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _format(int number) {
    final String s = number.toString();
    if (s.length <= 3) return s;
    final String last3 = s.substring(s.length - 3);
    String rem = s.substring(0, s.length - 3);
    final List<String> chunks = <String>[];
    while (rem.length > 2) {
      chunks.insert(0, rem.substring(rem.length - 2));
      rem = rem.substring(0, rem.length - 2);
    }
    if (rem.isNotEmpty) chunks.insert(0, rem);
    return '${chunks.join(',')},$last3';
  }
}

class _ReceiptIconPainter extends CustomPainter {
  const _ReceiptIconPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint body = Paint()..color = const Color(0xFF363636);
    final RRect r = RRect.fromRectAndRadius(
      Rect.fromLTWH(4 * s, 1.4 * s, 24 * s, 31.2 * s),
      Radius.circular(4 * s),
    );
    canvas.drawRRect(r, body);

    final Paint line = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.4 * s
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(9.3 * s, 10 * s), Offset(22.6 * s, 10 * s), line);
    canvas.drawLine(Offset(9.3 * s, 15.6 * s), Offset(22.6 * s, 15.6 * s), line);
    canvas.drawLine(Offset(9.3 * s, 21.2 * s), Offset(18 * s, 21.2 * s), line);
  }

  @override
  bool shouldRepaint(covariant _ReceiptIconPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _HandlingBagPainter extends CustomPainter {
  const _HandlingBagPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint fill = Paint()..color = const Color(0xFF363636);
    final RRect r = RRect.fromRectAndRadius(
      Rect.fromLTWH(4 * s, 9 * s, 24 * s, 24 * s),
      Radius.circular(5 * s),
    );
    canvas.drawRRect(r, fill);

    final Paint handle = Paint()
      ..color = const Color(0xFF363636)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.4 * s
      ..strokeCap = StrokeCap.round;

    final Path h = Path();
    h.moveTo(10 * s, 10 * s);
    h.cubicTo(10 * s, 3 * s, 22 * s, 3 * s, 22 * s, 10 * s);
    canvas.drawPath(h, handle);
  }

  @override
  bool shouldRepaint(covariant _HandlingBagPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _SurgeIconPainter extends CustomPainter {
  const _SurgeIconPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint circle = Paint()..color = const Color(0xFF363636);
    canvas.drawCircle(Offset(16 * s, 16 * s), 14.6 * s, circle);

    final Paint stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Path p = Path()
      ..moveTo(8 * s, 21 * s)
      ..lineTo(14 * s, 15 * s)
      ..lineTo(18 * s, 18 * s)
      ..lineTo(24 * s, 11 * s);
    canvas.drawPath(p, stroke);

    final Path arrow = Path()
      ..moveTo(19 * s, 11 * s)
      ..lineTo(24 * s, 11 * s)
      ..lineTo(24 * s, 16 * s);
    canvas.drawPath(arrow, stroke);
  }

  @override
  bool shouldRepaint(covariant _SurgeIconPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _DottedLinePainter extends CustomPainter {
  const _DottedLinePainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint p = Paint()
      ..color = const Color(0xFF535353)
      ..strokeWidth = 2 * s;
    final double dash = 4 * s;
    final double space = 4 * s;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, size.height / 2),
        Offset(x + dash > size.width ? size.width : x + dash, size.height / 2),
        p,
      );
      x += dash + space;
    }
  }

  @override
  bool shouldRepaint(covariant _DottedLinePainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _PerforationPainter extends CustomPainter {
  const _PerforationPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(1014 * s, 0);
    path.lineTo(1014 * s, 4 * s);

    final double step = 22 * s;
    double x = 1014 * s;
    bool down = true;
    while (x > 0) {
      final double nextX = (x - step).clamp(0.0, 1014 * s);
      final double y = down ? 14 * s : 4 * s;
      path.lineTo(nextX, y);
      x = nextX;
      down = !down;
    }
    path.lineTo(0, 0);
    path.close();
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant _PerforationPainter oldDelegate) =>
      oldDelegate.scale != scale;
}
