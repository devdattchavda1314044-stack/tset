import 'package:flutter/material.dart';

/// Price drop perforated ticket (Figma node `3:13476` / `3:13606`).
/// Dimensions: 146×64 at reference 1080 width.
class TopBuysTicket extends StatelessWidget {
  const TopBuysTicket({
    super.key,
    required this.price,
    required this.scale,
  });

  final String price;
  final double scale;

  static const double ticketWidth = 146.0;
  static const double ticketHeight = 64.0;
  static const double notchDiameter = 8.0;

  static const List<double> notchYs = <double>[8.0, 20.0, 32.0, 44.0, 56.0];

  @override
  Widget build(BuildContext context) {
    final double w = ticketWidth * scale;
    final double h = ticketHeight * scale;
    final double d = notchDiameter * scale;
    final double r = d / 2.0;

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          // Yellow ticket body
          Container(
            width: w,
            height: h,
            color: const Color(0xFFF7D760),
          ),
          // Left notches (white ellipses at x = -r)
          for (final double ny in notchYs)
            Positioned(
              left: -r,
              top: (ny - r) * scale,
              width: d,
              height: d,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          // Right notches (white ellipses at x = w - r)
          for (final double ny in notchYs)
            Positioned(
              right: -r,
              top: (ny - r) * scale,
              width: d,
              height: d,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          // Centered price text
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              price,
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontWeight: FontWeight.w900,
                fontSize: 48 * scale,
                height: 1.0,
                color: const Color(0xFF363631),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
