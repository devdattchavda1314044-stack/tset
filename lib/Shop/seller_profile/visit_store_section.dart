import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class VisitStoreSection extends StatelessWidget {
  const VisitStoreSection({super.key});
  @override
  Widget build(BuildContext context) => SellerSection(
    title: 'Visit our store',
    background: sellerSurface,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: sellerText('1.2 km away', 10, color: sellerMuted),
        ),
        const SizedBox(height: 12),
        Container(
          height: 216,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFEAEDE7),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: _MapPainter())),
              Center(
                child: Icon(Icons.location_on, size: 42, color: sellerRed),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        sellerText('Shop 12, Shivalik Arcade', 12, weight: FontWeight.w600),
        sellerText(
          'CG Road, Navrangpura\nAhmedabad, Gujarat 380009\nNear Municipal Market · Parking available',
          11,
          color: sellerMuted,
          height: 1.5,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            OutlinedButton(
              onPressed: () {},
              child: sellerText(
                'Get directions',
                11,
                weight: FontWeight.w600,
                color: sellerRed,
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () {},
              child: sellerText(
                'Copy address',
                11,
                weight: FontWeight.w600,
                color: sellerRed,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final p = Paint()
      ..color = Colors.white
      ..strokeWidth = 12;
    for (var y = 48.0; y < s.height; y += 72) {
      c.drawLine(Offset(0, y), Offset(s.width, y), p);
    }
    for (var x = 65.0; x < s.width; x += 105) {
      c.drawLine(Offset(x, 0), Offset(x, s.height), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
