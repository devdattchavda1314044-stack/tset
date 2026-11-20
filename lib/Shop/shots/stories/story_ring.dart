import 'package:flutter/material.dart';

class StoryRing extends StatelessWidget {
  const StoryRing({
    super.key,
    required this.isViewed,
    required this.child,
    this.size = 60.0,
    this.strokeWidth = 1.7,
  });

  final bool isViewed;
  final Widget child;
  final double size;
  final double strokeWidth;

  static const Color viewedColor = Color(0xFF51515A);

  static const LinearGradient unviewedGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      Color(0xFFFFAB3D),
      Color(0xFFFF3870),
      Color(0xFF8C47FF),
    ],
    stops: <double>[0.0, 0.5, 1.0],
  );

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _StoryRingPainter(
        isViewed: isViewed,
        strokeWidth: strokeWidth,
      ),
      child: SizedBox(
        width: size,
        height: size,
        child: Center(child: child),
      ),
    );
  }
}

class _StoryRingPainter extends CustomPainter {
  const _StoryRingPainter({
    required this.isViewed,
    required this.strokeWidth,
  });

  final bool isViewed;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (size.width - strokeWidth) / 2;

    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    if (isViewed) {
      paint.color = StoryRing.viewedColor;
    } else {
      paint.shader = StoryRing.unviewedGradient.createShader(rect);
    }

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(_StoryRingPainter oldDelegate) {
    return oldDelegate.isViewed != isViewed ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
