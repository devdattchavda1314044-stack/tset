import 'package:flutter/material.dart';

class DeckUpTicket extends StatelessWidget {
  const DeckUpTicket({
    super.key,
    required this.price,
    required this.scale,
    this.width,
  });

  final String price;
  final double scale;
  final double? width;

  static const double notchDiameter = 8.0;
  static const List<double> notchYs = <double>[8.0, 20.0, 32.0, 44.0, 56.0];

  @override
  Widget build(BuildContext context) {
    final double defaultWidth = price.length <= 3 ? 117.0 : 146.0;
    final double w = (width ?? defaultWidth) * scale;
    final double h = 64.0 * scale;
    final double d = notchDiameter * scale;
    final double r = d / 2.0;

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          Container(
            width: w,
            height: h,
            color: const Color(0xFFF7D760),
          ),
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
