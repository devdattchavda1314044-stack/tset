import 'package:flutter/material.dart';

class PaymentFooterSection extends StatelessWidget {
  const PaymentFooterSection({
    super.key,
    this.totalAmount = 1459,
    this.paymentMethod = 'BHIM UPI',
    this.onSelectPaymentMethod,
    this.onPlaceOrder,
  });

  final int totalAmount;
  final String paymentMethod;
  final VoidCallback? onSelectPaymentMethod;
  final VoidCallback? onPlaceOrder;

  static const double referenceWidth = 1080;
  static const double sectionHeight = 169;

  @override
  Widget build(BuildContext context) {
    final double s = MediaQuery.sizeOf(context).width / referenceWidth;

    return Container(
      width: double.infinity,
      height: sectionHeight * s,
      color: Colors.white,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 110 * s,
            top: 50 * s,
            child: GestureDetector(
              onTap: onSelectPaymentMethod,
              behavior: HitTestBehavior.opaque,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    'PAY USING',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 24 * s,
                      fontWeight: FontWeight.w400,
                      height: 30.72 / 24,
                      color: const Color(0xFF626262),
                    ),
                  ),
                  SizedBox(width: 8 * s),
                  CustomPaint(
                    size: Size(18.33 * s, 8 * s),
                    painter: _UpCaretPainter(s),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 22 * s,
            top: 100 * s,
            child: Text(
              paymentMethod,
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
            left: 424 * s,
            top: 22 * s,
            width: 632 * s,
            height: 124 * s,
            child: GestureDetector(
              onTap: onPlaceOrder,
              behavior: HitTestBehavior.opaque,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF328616),
                  borderRadius: BorderRadius.circular(36 * s),
                ),
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      left: (446 - 424) * s,
                      top: (50 - 22) * s,
                      child: Text(
                        '\u20b9${_format(totalAmount)}',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 32 * s,
                          fontWeight: FontWeight.w400,
                          height: 40.96 / 32,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Positioned(
                      left: (446 - 424) * s,
                      top: (92 - 22) * s,
                      child: Text(
                        'TOTAL',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 20 * s,
                          fontWeight: FontWeight.w400,
                          height: 25.6 / 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Positioned(
                      left: (772 - 424) * s,
                      top: (60 - 22) * s,
                      child: Text(
                        'Place Order',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 38 * s,
                          fontWeight: FontWeight.w400,
                          height: 51.2 / 38,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Positioned(
                      left: (1012 - 424) * s,
                      top: (74 - 22) * s,
                      width: 10 * s,
                      height: 20.17 * s,
                      child: CustomPaint(painter: _RightArrowPainter(s)),
                    ),
                  ],
                ),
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

class _UpCaretPainter extends CustomPainter {
  const _UpCaretPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint p = Paint()
      ..color = const Color(0xFF363636)
      ..style = PaintingStyle.fill;

    final Path path = Path()
      ..moveTo(0, 8 * s)
      ..lineTo(9.16 * s, 0)
      ..lineTo(18.33 * s, 8 * s)
      ..close();

    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant _UpCaretPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _RightArrowPainter extends CustomPainter {
  const _RightArrowPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;
    final Paint p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(10 * s, 10.08 * s)
      ..lineTo(0, 20.16 * s)
      ..close();

    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant _RightArrowPainter oldDelegate) =>
      oldDelegate.scale != scale;
}
