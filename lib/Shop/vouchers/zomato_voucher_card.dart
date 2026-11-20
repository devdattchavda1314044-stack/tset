import 'package:flutter/material.dart';

/// Reusable Zomato voucher card widget.
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:4`,
/// voucher frames `2:90` and `2:96` (181.5 × 41 each).
///
/// Each card displays:
/// - Red rounded square icon with "zomato" wordmark
/// - Voucher amount and title
/// - Eligibility criteria text
/// - Right chevron indicator
class ZomatoVoucherCard extends StatelessWidget {
  const ZomatoVoucherCard({
    super.key,
    required this.amount,
    required this.eligibilityText,
    this.scale = 1.0,
  });

  static const double referenceWidth = 181.5;
  static const double referenceHeight = 41.0;

  final String amount;
  final String eligibilityText;
  final double scale;

  @override
  Widget build(BuildContext context) {
    final double w = referenceWidth * scale;
    final double h = referenceHeight * scale;

    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: const Color(0xFFE9CA8D),
        borderRadius: BorderRadius.circular(8 * scale),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Brand icon · red rounded square (2:91 / 2:97)
          Positioned(
            left: 5.1 * scale,
            top: 5.2 * scale,
            child: _buildBrandIcon(scale),
          ),
          // Brand wordmark · zomato (2:92 / 2:98)
          // Figma places this as a sibling of the red square at (6.2, 16),
          // not centered inside the icon.
          Positioned(
            left: 6.2 * scale,
            top: 16 * scale,
            width: 29 * scale,
            height: 8 * scale,
            child: Text(
              'zomato',
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: TextStyle(
                fontSize: 7 * scale,
                height: 7.7 / 7,
                letterSpacing: -0.35 * scale,
                color: const Color(0xFFFFFFFF),
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          // Voucher title
          Positioned(
            left: 39 * scale,
            top: 8.7 * scale,
            width: 129.5 * scale,
            height: 12 * scale,
            child: Text(
              '$amount Zomato Voucher',
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: TextStyle(
                fontSize: 10.7 * scale,
                height: 11.77 / 10.7,
                color: const Color(0xFF10140D),
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          // Eligibility text
          Positioned(
            left: 39 * scale,
            top: 23 * scale,
            width: 132 * scale,
            height: 11 * scale,
            child: Text(
              eligibilityText,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: TextStyle(
                fontSize: 9.6 * scale,
                height: 10.56 / 9.6,
                color: const Color(0xFF10140D),
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          // Right chevron
          Positioned(
            left: 170 * scale,
            top: 16 * scale,
            child: _buildChevron(scale),
          ),
        ],
      ),
    );
  }

  /// Build the Zomato brand icon (red rounded square only).
  /// Wordmark is a sibling Positioned layer matching Figma nodes 2:92 / 2:98.
  Widget _buildBrandIcon(double scale) {
    return Container(
      width: 31 * scale,
      height: 31 * scale,
      decoration: BoxDecoration(
        color: const Color(0xFFE92E40),
        borderRadius: BorderRadius.circular(5.5 * scale),
      ),
    );
  }

  /// Build the right chevron icon using CustomPaint.
  Widget _buildChevron(double scale) {
    return CustomPaint(
      size: Size(4.3 * scale, 8.6 * scale),
      painter: _ChevronPainter(
        color: const Color(0xFF11160E),
        strokeWidth: 1.3 * scale,
      ),
    );
  }
}

/// Custom painter for the right chevron icon.
class _ChevronPainter extends CustomPainter {
  const _ChevronPainter({required this.color, required this.strokeWidth});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(0, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ChevronPainter oldDelegate) =>
      color != oldDelegate.color || strokeWidth != oldDelegate.strokeWidth;
}
