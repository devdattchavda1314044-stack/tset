import 'package:flutter/material.dart';

class BrowseFrequentPurchases extends StatelessWidget {
  final VoidCallback? onTap;

  const BrowseFrequentPurchases({super.key, this.onTap});

  static const double referenceWidth = 400.0;
  static const double boxHeight = 46.0;
  static const String imageAsset =
      'assets/shop/frequently_bought/browse_frequent_purchases_assortment.png';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : referenceWidth;
        final double scale = width / referenceWidth;

        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 12.0 * scale,
            vertical: 4.0 * scale,
          ),
          child: Material(
            color: const Color(0xFFE5F3F3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0 * scale),
              side: BorderSide(
                color: const Color(0xFFE5F3F3),
                width: 0.6 * scale,
              ),
            ),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(8.0 * scale),
              child: SizedBox(
                width: 376.0 * scale,
                height: boxHeight * scale,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      imageAsset,
                      width: 66.0 * scale,
                      height: 38.0 * scale,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(width: 8.0 * scale),
                    Text(
                      'See all products',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12.0 * scale,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF3E4C87),
                        height: 15 / 12,
                      ),
                    ),
                    SizedBox(width: 8.0 * scale),
                    CustomPaint(
                      size: Size(5.0 * scale, 8.0 * scale),
                      painter: const _ForwardChevronPainter(
                        color: Color(0xFF3E4C87),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ForwardChevronPainter extends CustomPainter {
  final Color color;

  const _ForwardChevronPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ForwardChevronPainter oldDelegate) =>
      color != oldDelegate.color;
}
