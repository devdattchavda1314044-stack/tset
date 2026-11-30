import 'package:flutter/material.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({super.key, this.onBack});

  final VoidCallback? onBack;

  static const double referenceWidth = 1080;
  static const Color _textColor = Color(0xFF363636);

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.sizeOf(context).width / referenceWidth;
    return SizedBox(
      width: double.infinity,
      height: 246 * scale,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Color(0x1A000000),
              offset: Offset(0, 6),
              blurRadius: 10,
            ),
          ],
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 34 * scale,
              top: 110 * scale,
              child: _HeaderButton(
                size: 112 * scale,
                onTap: onBack,
                child: CustomPaint(
                  size: Size.square(50 * scale),
                  painter: _BackArrowPainter(scale: scale),
                ),
              ),
            ),
            Positioned(
              left: 180 * scale,
              top: 146 * scale,
              width: 169 * scale,
              height: 49 * scale,
              child: Text(
                'Checkout',
                style: TextStyle(
                  color: _textColor,
                  fontFamily: 'Montserrat',
                  fontSize: 34 * scale,
                  fontWeight: FontWeight.w600,
                  height: 48.64 / 34,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({required this.size, required this.child, this.onTap});

  final double size;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget button = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFF0F0F2), width: size / 56),
      ),
      child: child,
    );
    if (onTap == null) return button;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: button,
    );
  }
}

class _BackArrowPainter extends CustomPainter {
  const _BackArrowPainter({required this.scale});

  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0xFF363636)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.6 * scale
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final Path path = Path()
      ..moveTo(41.67 * scale, 25 * scale)
      ..lineTo(8.33 * scale, 25 * scale)
      ..moveTo(8.33 * scale, 25 * scale)
      ..lineTo(25 * scale, 8.33 * scale)
      ..moveTo(8.33 * scale, 25 * scale)
      ..lineTo(25 * scale, 41.67 * scale);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BackArrowPainter oldDelegate) =>
      oldDelegate.scale != scale;
}


