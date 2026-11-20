import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../models/product_list_item.dart';

class ProductCardDetails extends StatelessWidget {
  final ProductListItem product;
  final double scale;

  const ProductCardDetails({
    super.key,
    required this.product,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Product Name
        Text(
          product.name,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 16.5 * scale,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF282830),
            height: 22.0 / 16.5,
          ),
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
        ),

        // Benefit tags (if present)
        if (product.benefitTags != null && product.benefitTags!.isNotEmpty) ...[
          SizedBox(height: 4 * scale),
          Wrap(
            spacing: 4 * scale,
            runSpacing: 4 * scale,
            children: product.benefitTags!.map((tag) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 6 * scale,
                  vertical: 2 * scale,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCF6E6),
                  borderRadius: BorderRadius.circular(3 * scale),
                  border: Border.all(
                    color: const Color(0xFFE8DFC4),
                    width: 0.5,
                  ),
                ),
                child: Text(
                  tag,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11 * scale,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF5E4A08),
                  ),
                ),
              );
            }).toList(),
          ),
        ],

        SizedBox(height: 6 * scale),

        // Customer Rating or Popularity indicator
        if (product.popularityText != null) ...[
          Text(
            product.popularityText!,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 14 * scale,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF566176),
            ),
          ),
        ] else ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 0; i < 5; i++) ...[
                SvgPicture.asset(
                  i < product.rating.round()
                      ? 'assets/shop/product_list/card/star.svg'
                      : 'assets/shop/product_list/card/star_outline.svg',
                  width: 13 * scale,
                  height: 13 * scale,
                ),
                if (i < 4) SizedBox(width: 2.5 * scale),
              ],
              SizedBox(width: 6 * scale),
              Flexible(
                child: Text(
                  product.ratingCount,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12 * scale,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF566176),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],

        SizedBox(height: 5 * scale),

        // Delivery time and Stock
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12 * scale,
          runSpacing: 4 * scale,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Clock icon
                Container(
                  width: 10 * scale,
                  height: 10 * scale,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8990A0),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF667083),
                      width: 0.6,
                    ),
                  ),
                  child: Center(
                    child: CustomPaint(
                      size: Size(5 * scale, 5 * scale),
                      painter: _ClockHandsPainter(),
                    ),
                  ),
                ),
                SizedBox(width: 4 * scale),
                Text(
                  product.deliveryTime,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12 * scale,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF566176),
                  ),
                ),
              ],
            ),

            // Stock level indicator (if present)
            if (product.stockLeft != null)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20 * scale,
                    height: 11 * scale,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2 * scale),
                      border: Border.all(
                        color: const Color(0xFF7E8397),
                        width: 1,
                      ),
                    ),
                    padding: EdgeInsets.all(1.5 * scale),
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: 6 * scale,
                      height: 7 * scale,
                      decoration: BoxDecoration(
                        color: const Color(0xFF7E8397),
                        borderRadius: BorderRadius.circular(1 * scale),
                      ),
                    ),
                  ),
                  SizedBox(width: 4 * scale),
                  Text(
                    product.stockLeft!,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12 * scale,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF566176),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

class _ClockHandsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    // 12 o'clock hand
    canvas.drawLine(center, Offset(center.dx, 0), paint);
    // 3 o'clock hand
    canvas.drawLine(center, Offset(size.width, center.dy), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
