import 'package:flutter/material.dart';

class BrowsePartyProductsSection extends StatelessWidget {
  const BrowsePartyProductsSection({
    super.key,
    this.onTap,
    this.imageAsset = kAssortmentAsset,
  });

  static const String kAssortmentAsset =
      'assets/shop/weekend_party_deals/browse_party_products_assortment.png';
  static const double referenceWidth = 400.0;
  static const double referenceHeight = 90.0;

  final VoidCallback? onTap;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : referenceWidth;
        final double scale = width / referenceWidth;
        final double height = referenceHeight * scale;

        return SizedBox(
          width: width,
          height: height,
          child: Padding(
            padding: EdgeInsets.only(
              left: 12.0 * scale,
              top: 22.0 * scale,
              right: 12.0 * scale,
              bottom: 22.0 * scale,
            ),
            child: Center(
              child: Material(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0 * scale),
                  side: BorderSide(
                    color: const Color(0xFFE3E5ED),
                    width: 0.6 * scale,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onTap,
                  child: SizedBox(
                    width: 376.0 * scale,
                    height: 46.0 * scale,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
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
                          painter: _TrianglePainter(
                            color: const Color(0xFF3E4C87),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TrianglePainter extends CustomPainter {
  const _TrianglePainter({required this.color});

  final Color color;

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
  bool shouldRepaint(covariant _TrianglePainter oldDelegate) =>
      oldDelegate.color != color;
}
