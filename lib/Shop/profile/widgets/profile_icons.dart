import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../profile_theme.dart';

/// Signature for a glyph drawn inside a 24 x 24 design box.
typedef ProfileIconDraw = void Function(Canvas canvas, Paint stroke);

/// A crisp, single-colour line glyph used across the profile rows.
class ProfileGlyph extends StatelessWidget {
  const ProfileGlyph(
    this.draw, {
    super.key,
    this.size = 20,
    this.color = ProfileTheme.textPrimary,
    this.strokeWidth = 1.9,
  });

  final ProfileIconDraw draw;
  final double size;
  final Color color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _GlyphPainter(
        draw: draw,
        color: color,
        strokeWidth: strokeWidth,
      ),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  const _GlyphPainter({
    required this.draw,
    required this.color,
    required this.strokeWidth,
  });

  final ProfileIconDraw draw;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.shortestSide / 24.0;
    canvas.save();
    canvas.scale(s);
    final Paint stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    draw(canvas, stroke);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GlyphPainter oldDelegate) {
    return oldDelegate.draw != draw ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// The custom 24 x 24 line icons used by the profile menu.
class ProfileIcons {
  const ProfileIcons._();

  static Paint _fill(Paint stroke) => Paint()
    ..color = stroke.color
    ..style = PaintingStyle.fill
    ..isAntiAlias = true;

  static void backArrow(Canvas c, Paint p) {
    c.drawLine(const Offset(20.6, 12.0), const Offset(4.4, 12.0), p);
    c.drawPath(
      Path()
        ..moveTo(11.2, 5.2)
        ..lineTo(4.4, 12.0)
        ..lineTo(11.2, 18.8),
      p,
    );
  }

  static void person(Canvas c, Paint p) {
    final Paint fill = _fill(p);
    c.drawCircle(const Offset(12, 7.4), 4.5, fill);
    c.drawPath(
      Path()
        ..moveTo(3.4, 20.8)
        ..cubicTo(3.6, 15.7, 7.1, 13.4, 12.0, 13.4)
        ..cubicTo(16.9, 13.4, 20.4, 15.7, 20.6, 20.8)
        ..close(),
      fill,
    );
  }

  static void phone(Canvas c, Paint p) {
    c.drawRRect(
      RRect.fromLTRBR(7.2, 2.6, 16.8, 21.4, const Radius.circular(2.4)),
      p,
    );
    c.drawLine(const Offset(10.4, 5.0), const Offset(13.6, 5.0), p);
    c.drawCircle(const Offset(12, 18.2), 0.9, _fill(p));
  }

  static void sun(Canvas c, Paint p) {
    c.drawCircle(const Offset(12, 12), 4.4, p);
    for (int i = 0; i < 8; i++) {
      final double a = i * math.pi / 4;
      final Offset from = Offset(12 + 6.4 * math.cos(a), 12 + 6.4 * math.sin(a));
      final Offset to = Offset(12 + 8.8 * math.cos(a), 12 + 8.8 * math.sin(a));
      c.drawLine(from, to, p);
    }
  }

  static void sliders(Canvas c, Paint p) {
    const List<double> ys = <double>[7.8, 16.2];
    const List<double> knobs = <double>[9.0, 15.0];
    for (int i = 0; i < ys.length; i++) {
      c.drawLine(Offset(3.4, ys[i]), Offset(20.6, ys[i]), p);
      final Offset knob = Offset(knobs[i], ys[i]);
      c.drawCircle(knob, 2.8, Paint()..color = Colors.white);
      c.drawCircle(knob, 2.8, p);
    }
  }

  static void creditCardPortrait(Canvas c, Paint p) {
    c.drawRRect(
      RRect.fromLTRBR(5.6, 3.2, 18.4, 20.8, const Radius.circular(2.0)),
      p,
    );
    final RRect chip = RRect.fromLTRBR(
      13.2,
      5.8,
      16.4,
      9.0,
      const Radius.circular(0.6),
    );
    c.drawRRect(chip, _fill(p));
    final RRect stripe = RRect.fromLTRBR(
      7.2,
      11.4,
      15.6,
      13.4,
      const Radius.circular(0.4),
    );
    c.drawRRect(stripe, _fill(p));
  }

  static void addressBook(Canvas c, Paint p) {
    final Path left = Path()
      ..moveTo(11.6, 5.6)
      ..cubicTo(9.4, 4.3, 6.4, 4.1, 4.0, 5.3)
      ..lineTo(4.0, 19.2)
      ..cubicTo(6.4, 18.1, 9.4, 18.5, 11.6, 19.9)
      ..close();
    c.drawPath(left, p);
    final Path right = Path()
      ..moveTo(12.4, 5.6)
      ..cubicTo(14.6, 4.3, 17.6, 4.1, 20.0, 5.3)
      ..lineTo(20.0, 19.2)
      ..cubicTo(17.6, 18.1, 14.6, 18.5, 12.4, 19.9)
      ..close();
    c.drawPath(right, p);
    c.drawLine(const Offset(12, 5.6), const Offset(12, 19.9), p);
    final Path bookmark = Path()
      ..moveTo(16.2, 4.8)
      ..lineTo(16.2, 10.2)
      ..lineTo(17.7, 8.8)
      ..lineTo(19.2, 10.2)
      ..lineTo(19.2, 5.2);
    c.drawPath(bookmark, p);
  }

  static void recipeMug(Canvas c, Paint p) {
    final Path body = Path()
      ..moveTo(4.6, 10.0)
      ..lineTo(17.0, 10.0)
      ..lineTo(17.0, 15.2)
      ..cubicTo(17.0, 18.4, 14.9, 20.0, 11.2, 20.0)
      ..cubicTo(7.5, 20.0, 4.6, 18.4, 4.6, 15.2)
      ..close();
    c.drawPath(body, p);
    final Path handle = Path()
      ..moveTo(17.0, 11.4)
      ..cubicTo(20.4, 10.8, 21.2, 15.8, 17.2, 16.4);
    c.drawPath(handle, p);
    c.drawLine(const Offset(4.4, 10.0), const Offset(17.2, 10.0), p);
    for (final double x in <double>[7.6, 10.9, 14.2]) {
      final Path steam = Path()
        ..moveTo(x, 7.6)
        ..cubicTo(x - 1.1, 6.4, x + 1.0, 5.4, x - 0.1, 3.4);
      c.drawPath(steam, p);
    }
  }

  static void heart(Canvas c, Paint p) {
    final Path path = Path()
      ..moveTo(12, 20.2)
      ..cubicTo(3.9, 14.6, 2.7, 9.5, 5.4, 6.7)
      ..cubicTo(8.0, 4.0, 11.1, 5.2, 12, 7.7)
      ..cubicTo(12.9, 5.2, 16.0, 4.0, 18.6, 6.7)
      ..cubicTo(21.3, 9.5, 20.1, 14.6, 12, 20.2)
      ..close();
    c.drawPath(path, p);
  }

  static void gstDocument(Canvas c, Paint p) {
    final Path path = Path()
      ..moveTo(6.0, 4.0)
      ..lineTo(18.0, 4.0)
      ..lineTo(18.0, 20.0)
      ..lineTo(16.0, 18.9)
      ..lineTo(14.0, 20.0)
      ..lineTo(12.0, 18.9)
      ..lineTo(10.0, 20.0)
      ..lineTo(8.0, 18.9)
      ..lineTo(6.0, 20.0)
      ..close();
    c.drawPath(path, p);
    for (final double y in <double>[8.4, 11.7, 15.0]) {
      c.drawLine(Offset(9.0, y), Offset(15.0, y), p);
    }
  }

  static void gift(Canvas c, Paint p) {
    c.drawRRect(
      RRect.fromLTRBR(4.6, 10.2, 19.4, 20.2, const Radius.circular(1.6)),
      p,
    );
    c.drawRRect(
      RRect.fromLTRBR(3.4, 6.9, 20.6, 10.8, const Radius.circular(1.2)),
      p,
    );
    c.drawLine(const Offset(12, 7.0), const Offset(12, 20.0), p);
    final Path leftBow = Path()
      ..moveTo(11.8, 7.0)
      ..cubicTo(7.2, 3.0, 5.6, 5.6, 9.2, 7.0);
    c.drawPath(leftBow, p);
    final Path rightBow = Path()
      ..moveTo(12.2, 7.0)
      ..cubicTo(16.8, 3.0, 18.4, 5.6, 14.8, 7.0);
    c.drawPath(rightBow, p);
  }

  static void prescription(Canvas c, Paint p) {
    final Path path = Path()
      ..moveTo(6.0, 3.6)
      ..lineTo(14.8, 3.6)
      ..lineTo(18.6, 7.4)
      ..lineTo(18.6, 20.4)
      ..lineTo(6.0, 20.4)
      ..close();
    c.drawPath(path, p);
    c.drawPath(
      Path()
        ..moveTo(14.8, 3.6)
        ..lineTo(14.8, 7.4)
        ..lineTo(18.6, 7.4),
      p,
    );
    for (final double y in <double>[11.0, 14.4, 17.6]) {
      c.drawLine(Offset(9.0, y), Offset(15.4, y), p);
    }
  }

  static void paymentCard(Canvas c, Paint p) {
    c.drawRRect(
      RRect.fromLTRBR(3.0, 6.8, 21.0, 17.8, const Radius.circular(2.0)),
      p,
    );
    c.drawLine(const Offset(3.0, 10.2), const Offset(21.0, 10.2), p);
    c.drawLine(const Offset(6.0, 14.2), const Offset(9.4, 14.2), p);
  }

  static void wallet(Canvas c, Paint p) {
    c.drawRRect(
      RRect.fromLTRBR(9.0, 5.0, 18.2, 10.4, const Radius.circular(1.6)),
      p,
    );
    c.drawRRect(
      RRect.fromLTRBR(4.0, 8.4, 20.0, 19.6, const Radius.circular(2.2)),
      p,
    );
    c.drawLine(const Offset(4.0, 11.4), const Offset(20.0, 11.4), p);
    c.drawCircle(const Offset(16.2, 15.2), 1.5, p);
    c.drawLine(const Offset(7.2, 15.2), const Offset(10.4, 15.2), p);
  }

  static void rewardsBag(Canvas c, Paint p) {
    c.drawRRect(
      RRect.fromLTRBR(5.4, 7.6, 18.6, 20.2, const Radius.circular(3.0)),
      p,
    );
    c.drawPath(
      Path()
        ..moveTo(8.9, 7.6)
        ..cubicTo(8.9, 3.8, 15.1, 3.8, 15.1, 7.6),
      p,
    );
    c.drawLine(const Offset(12, 9.2), const Offset(12, 15.6), p);
    c.drawCircle(const Offset(12, 17.6), 0.9, _fill(p));
  }

  static void donationReceipt(Canvas c, Paint p) {
    final Path path = Path()
      ..moveTo(6.2, 3.4)
      ..lineTo(17.8, 3.4)
      ..lineTo(17.8, 20.2)
      ..lineTo(16.0, 19.1)
      ..lineTo(14.2, 20.2)
      ..lineTo(12.4, 19.1)
      ..lineTo(10.6, 20.2)
      ..lineTo(8.8, 19.1)
      ..lineTo(7.0, 20.2)
      ..lineTo(6.2, 19.6)
      ..close();
    c.drawPath(path, p);
    c.drawPath(
      Path()
        ..moveTo(17.8, 3.4)
        ..cubicTo(21.2, 3.6, 21.4, 7.4, 18.6, 7.6)
        ..cubicTo(17.2, 7.7, 16.9, 5.6, 18.5, 5.3),
      p,
    );
    for (final double y in <double>[9.4, 12.6, 15.8]) {
      c.drawLine(Offset(9.2, y), Offset(15.2, y), p);
    }
  }

  static void feedingIndia(Canvas c, Paint p) {
    // "fi" ligature: a rounded f with a dotted i.
    final Path f = Path()
      ..moveTo(10.6, 21.0)
      ..lineTo(10.6, 7.8)
      ..cubicTo(10.6, 3.4, 13.6, 3.2, 15.0, 4.6);
    c.drawPath(f, p);
    c.drawLine(const Offset(7.4, 8.8), const Offset(13.8, 8.8), p);
    c.drawLine(const Offset(17.0, 8.8), const Offset(17.0, 21.0), p);
    c.drawCircle(const Offset(17.0, 5.2), 1.1, _fill(p));
  }

  static void share(Canvas c, Paint p) {
    c.drawPath(
      Path()
        ..moveTo(5.0, 11.4)
        ..lineTo(5.0, 19.6)
        ..lineTo(19.0, 19.6)
        ..lineTo(19.0, 11.4),
      p,
    );
    c.drawLine(const Offset(12, 16.2), const Offset(12, 3.6), p);
    c.drawPath(
      Path()
        ..moveTo(8.4, 7.2)
        ..lineTo(12, 3.6)
        ..lineTo(15.6, 7.2),
      p,
    );
  }

  static void info(Canvas c, Paint p) {
    c.drawCircle(const Offset(12, 12), 8.4, p);
    c.drawLine(const Offset(12, 11.0), const Offset(12, 16.4), p);
    c.drawCircle(const Offset(12, 7.9), 0.9, _fill(p));
  }

  static void sellBasket(Canvas c, Paint p) {
    final Path basket = Path()
      ..moveTo(5.0, 11.2)
      ..lineTo(19.0, 11.2)
      ..lineTo(17.4, 19.8)
      ..lineTo(6.6, 19.8)
      ..close();
    c.drawPath(basket, p);
    c.drawLine(const Offset(4.4, 11.2), const Offset(19.6, 11.2), p);
    c.drawLine(const Offset(10.0, 13.2), const Offset(10.0, 17.8), p);
    c.drawLine(const Offset(14.0, 13.2), const Offset(14.0, 17.8), p);
    c.drawLine(const Offset(8.4, 16.2), const Offset(15.6, 16.2), p);
    // Produce.
    c.drawOval(
      Rect.fromCenter(center: const Offset(9.0, 7.4), width: 5.4, height: 6.8),
      p,
    );
    c.drawOval(
      Rect.fromCenter(center: const Offset(14.8, 7.0), width: 6.2, height: 7.4),
      p,
    );
    c.drawPath(
      Path()
        ..moveTo(14.6, 3.8)
        ..cubicTo(15.2, 2.4, 17.2, 2.4, 17.4, 4.2),
      p,
    );
  }

  static void privacyLock(Canvas c, Paint p) {
    c.drawPath(
      Path()
        ..moveTo(8.2, 10.0)
        ..lineTo(8.2, 7.6)
        ..cubicTo(8.2, 3.8, 15.8, 3.8, 15.8, 7.6)
        ..lineTo(15.8, 10.0),
      p,
    );
    c.drawRRect(
      RRect.fromLTRBR(5.6, 10.0, 18.4, 20.0, const Radius.circular(2.4)),
      p,
    );
    c.drawLine(const Offset(8.2, 16.6), const Offset(15.8, 16.6), p);
    for (final double x in <double>[9.8, 12.0, 14.2]) {
      c.drawCircle(Offset(x, 18.2), 0.7, _fill(p));
    }
  }

  static void bell(Canvas c, Paint p) {
    final Path path = Path()
      ..moveTo(5.4, 17.0)
      ..cubicTo(7.2, 15.9, 7.0, 13.8, 7.0, 11.8)
      ..cubicTo(7.0, 7.4, 8.9, 4.9, 12.0, 4.9)
      ..cubicTo(15.1, 4.9, 17.0, 7.4, 17.0, 11.8)
      ..cubicTo(17.0, 13.8, 16.8, 15.9, 18.6, 17.0)
      ..close();
    c.drawPath(path, p);
    c.drawPath(
      Path()
        ..moveTo(10.4, 18.4)
        ..cubicTo(10.8, 19.8, 13.2, 19.8, 13.6, 18.4),
      p,
    );
    c.drawLine(const Offset(12, 2.8), const Offset(12, 4.8), p);
  }

  static void android(Canvas c, Paint p) {
    final Paint fill = _fill(p);
    // Antennae.
    c.drawLine(const Offset(8.7, 5.3), const Offset(6.7, 2.7), p);
    c.drawLine(const Offset(15.3, 5.3), const Offset(17.3, 2.7), p);
    // Solid domed head.
    final Path head = Path()
      ..moveTo(6.9, 10.6)
      ..lineTo(6.9, 8.2)
      ..cubicTo(6.9, 5.2, 9.0, 3.6, 12.0, 3.6)
      ..cubicTo(15.0, 3.6, 17.1, 5.2, 17.1, 8.2)
      ..lineTo(17.1, 10.6)
      ..close();
    c.drawPath(head, fill);
    // Eyes.
    c.drawCircle(const Offset(9.9, 7.7), 0.95, Paint()..color = Colors.white);
    c.drawCircle(const Offset(14.1, 7.7), 0.95, Paint()..color = Colors.white);
    // Rounded body with a thick outline.
    c.drawRRect(
      RRect.fromLTRBR(5.4, 11.4, 18.6, 19.4, const Radius.circular(3.0)),
      fill,
    );
    c.drawRRect(
      RRect.fromLTRBR(7.0, 12.9, 17.0, 17.9, const Radius.circular(1.8)),
      Paint()..color = Colors.white,
    );
    // Legs.
    c.drawLine(const Offset(9.4, 19.4), const Offset(9.0, 22.4), p);
    c.drawLine(const Offset(14.6, 19.4), const Offset(15.0, 22.4), p);
  }

  static void logout(Canvas c, Paint p) {
    // Door outline with a gap on the left for the arrow.
    final Path door = Path()
      ..moveTo(10.6, 8.4)
      ..lineTo(10.6, 6.6)
      ..quadraticBezierTo(10.6, 4.2, 13.0, 4.2)
      ..lineTo(17.2, 4.2)
      ..quadraticBezierTo(19.8, 4.2, 19.8, 6.8)
      ..lineTo(19.8, 17.4)
      ..quadraticBezierTo(19.8, 20.0, 17.2, 20.0)
      ..lineTo(13.0, 20.0)
      ..quadraticBezierTo(10.6, 20.0, 10.6, 17.6)
      ..lineTo(10.6, 15.8);
    c.drawPath(door, p);
    // Door panel edge.
    c.drawLine(const Offset(15.0, 8.6), const Offset(15.0, 15.4), p);
    // Arrow.
    c.drawLine(const Offset(15.0, 12.0), const Offset(4.4, 12.0), p);
    c.drawPath(
      Path()
        ..moveTo(7.6, 8.8)
        ..lineTo(4.4, 12.0)
        ..lineTo(7.6, 15.2),
      p,
    );
  }
}

/// A thin light-grey chevron used at the trailing edge of rows.
class ProfileChevron extends StatelessWidget {
  const ProfileChevron({
    super.key,
    this.size = 15,
    this.color = ProfileTheme.chevron,
    this.down = false,
  });

  final double size;
  final Color color;
  final bool down;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: down ? math.pi / 2 : 0,
      child: ProfileGlyph(
        (Canvas canvas, Paint paint) {
          canvas.drawPath(
            Path()
              ..moveTo(9.4, 6.4)
              ..lineTo(15.0, 12.0)
              ..lineTo(9.4, 17.6),
            paint,
          );
        },
        size: size,
        color: color,
        strokeWidth: 2.3,
      ),
    );
  }
}

/// Small solid play triangle used by "Enter details".
class PlayTriangle extends StatelessWidget {
  const PlayTriangle({
    super.key,
    this.height = 9,
    this.color = ProfileTheme.green,
  });

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(height * 0.8, height),
      painter: _PlayTrianglePainter(color),
    );
  }
}

class _PlayTrianglePainter extends CustomPainter {
  const _PlayTrianglePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _PlayTrianglePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

/// Wordmark-style "fi" mark used by the Feeding India row.
class FeedingIndiaMark extends StatelessWidget {
  const FeedingIndiaMark({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: Text(
          'fi',
          style: TextStyle(
            fontFamily: ProfileTheme.fontFamily,
            fontSize: size * 0.98,
            fontWeight: FontWeight.w900,
            height: 1.0,
            letterSpacing: -1.1 * size / 20,
            color: ProfileTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}

/// Two-tier birthday cake artwork for the banner.
class BirthdayCakeArt extends StatelessWidget {
  const BirthdayCakeArt({super.key, this.width = 110, this.height = 64});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: const _BirthdayCakePainter(),
    );
  }
}

class _BirthdayCakePainter extends CustomPainter {
  const _BirthdayCakePainter();

  static const double _designWidth = 110;
  static const double _designHeight = 64;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / _designWidth, size.height / _designHeight);

    // Plate peeking out beneath the cake.
    final Path plate = Path()
      ..moveTo(18, 62.6)
      ..quadraticBezierTo(58, 60.8, 100, 62.6)
      ..lineTo(100, 64)
      ..lineTo(18, 64)
      ..close();
    canvas.drawPath(plate, Paint()..color = const Color(0xFFFDFBF4));

    // Bottom tier.
    final Rect bottomRect = Rect.fromLTRB(23, 42, 97, 63);
    final Paint bottomPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[
          Color(0xFFD8A45C),
          Color(0xFFF6CE7C),
          Color(0xFFFBE79A),
          Color(0xFFE2AE55),
        ],
        stops: <double>[0.0, 0.3, 0.66, 1.0],
      ).createShader(bottomRect);
    final Path bottom = Path()
      ..moveTo(26, 42)
      ..lineTo(94, 42)
      ..quadraticBezierTo(97, 42, 97, 45.5)
      ..lineTo(96, 59)
      ..quadraticBezierTo(95.6, 63, 90.5, 63)
      ..lineTo(29.5, 63)
      ..quadraticBezierTo(24.4, 63, 24, 59)
      ..lineTo(23, 45.5)
      ..quadraticBezierTo(23, 42, 26, 42)
      ..close();
    canvas.drawPath(bottom, bottomPaint);

    // Top tier.
    final Rect topRect = Rect.fromLTRB(30, 25, 78, 47);
    final Paint topPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[
          Color(0xFFDCA65C),
          Color(0xFFF6D180),
          Color(0xFFFBE79A),
          Color(0xFFEAB75E),
        ],
        stops: <double>[0.0, 0.35, 0.65, 1.0],
      ).createShader(topRect);
    final Path top = Path()
      ..moveTo(30.5, 32)
      ..cubicTo(30.5, 28, 33.5, 25, 39, 25)
      ..lineTo(69, 25)
      ..cubicTo(74.5, 25, 77.5, 28, 77.5, 32)
      ..lineTo(78, 42)
      ..quadraticBezierTo(78, 47, 73.5, 47)
      ..lineTo(34.5, 47)
      ..quadraticBezierTo(30, 47, 30, 42)
      ..close();
    canvas.drawPath(top, topPaint);

    final Paint icing = Paint()..color = const Color(0xFFFFFCF3);

    // Bottom-tier icing: a soft band with rounded lobes and short side drips.
    canvas.drawRRect(
      RRect.fromLTRBR(23, 42, 97, 46.5, const Radius.circular(2.6)),
      icing,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(23, 43, 28.5, 53, const Radius.circular(2.8)),
      icing,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(91.5, 43, 97, 52, const Radius.circular(2.8)),
      icing,
    );
    for (final (double x, double y, double r)
        in <(double, double, double)>[
          (29.5, 46.5, 4.6),
          (38.0, 47.6, 5.4),
          (47.0, 46.6, 4.4),
          (56.0, 48.2, 5.8),
          (65.0, 46.8, 4.6),
          (74.0, 47.8, 5.2),
          (83.0, 46.6, 4.4),
          (91.0, 47.4, 4.8),
        ]) {
      canvas.drawCircle(Offset(x, y), r, icing);
    }

    // Top-tier icing: domed cap with a wavy edge and short side drips.
    final Path topIcing = Path()
      ..moveTo(29.5, 31)
      ..cubicTo(29.5, 27.2, 33.0, 24.5, 39.0, 24.5)
      ..lineTo(69.0, 24.5)
      ..cubicTo(75.0, 24.5, 78.5, 27.2, 78.5, 31)
      ..lineTo(78.5, 32.4)
      ..cubicTo(76.0, 35.2, 73.5, 34.6, 71.5, 32.4)
      ..cubicTo(69.0, 35.6, 66.5, 35.0, 64.5, 32.4)
      ..cubicTo(62.0, 34.8, 59.5, 34.8, 57.5, 32.4)
      ..cubicTo(55.0, 35.6, 52.0, 35.0, 50.0, 32.4)
      ..cubicTo(47.5, 34.8, 45.0, 34.8, 43.0, 32.4)
      ..cubicTo(40.5, 35.2, 38.0, 34.6, 36.0, 32.4)
      ..cubicTo(34.0, 34.2, 31.5, 34.2, 29.5, 32.2)
      ..close();
    canvas.drawPath(topIcing, icing);
    // Side drips.
    canvas.drawRRect(
      RRect.fromLTRBR(29.5, 27.5, 33.5, 37.5, const Radius.circular(2.4)),
      icing,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(74.5, 27.5, 78.5, 36.5, const Radius.circular(2.4)),
      icing,
    );

    // Candle.
    canvas.drawRRect(
      RRect.fromLTRBR(51.5, 16.2, 53.7, 25.8, const Radius.circular(1.1)),
      Paint()..color = const Color(0xFFE8504A),
    );
    canvas.drawLine(
      const Offset(52.2, 17.4),
      const Offset(52.2, 24.6),
      Paint()
        ..color = const Color(0xFFFF8C7E)
        ..strokeWidth = 0.7
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      const Offset(52.6, 16.2),
      const Offset(52.6, 15.0),
      Paint()
        ..color = const Color(0xFF6B4B2A)
        ..strokeWidth = 0.8
        ..strokeCap = StrokeCap.round,
    );
    final Path flame = Path()
      ..moveTo(52.6, 5.4)
      ..cubicTo(55.6, 8.8, 55.4, 12.8, 52.6, 15.0)
      ..cubicTo(49.8, 12.8, 49.6, 8.8, 52.6, 5.4)
      ..close();
    canvas.drawPath(flame, Paint()..color = const Color(0xFFF2A03D));
    canvas.drawPath(
      Path()
        ..moveTo(52.6, 8.4)
        ..cubicTo(54.1, 10.2, 53.9, 12.4, 52.6, 13.6)
        ..cubicTo(51.3, 12.4, 51.1, 10.2, 52.6, 8.4)
        ..close(),
      Paint()..color = const Color(0xFFFFD978),
    );

    // Sprinkles.
    final Paint sprinkle = Paint()
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;
    const List<(Offset, Offset, Color)> sprinkles = <(Offset, Offset, Color)>[
      (Offset(31, 57), Offset(32.4, 56.4), Color(0xFFE39A9A)),
      (Offset(40, 59), Offset(41.4, 59.6), Color(0xFF9CCB86)),
      (Offset(49, 56.6), Offset(50.2, 58), Color(0xFFC9B6E4)),
      (Offset(58, 58.4), Offset(59.4, 57.8), Color(0xFFF2C96B)),
      (Offset(67, 56.8), Offset(68.4, 57.8), Color(0xFF9CCB86)),
      (Offset(76, 58.6), Offset(77.2, 57.6), Color(0xFFE39A9A)),
      (Offset(84, 56.8), Offset(85.4, 57.6), Color(0xFFC9B6E4)),
      (Offset(38, 38.6), Offset(39.2, 39.6), Color(0xFFE39A9A)),
      (Offset(47, 40.4), Offset(48.4, 39.8), Color(0xFF9CCB86)),
      (Offset(58, 38.8), Offset(59.2, 39.8), Color(0xFFC9B6E4)),
      (Offset(68, 40.2), Offset(69.4, 39.4), Color(0xFFF2C96B)),
    ];
    for (final (Offset a, Offset b, Color color) in sprinkles) {
      sprinkle.color = color;
      canvas.drawLine(a, b, sprinkle);
    }

    // Sparkles around the cake.
    final Paint sparkle = Paint()
      ..color = const Color(0xFFEFC65E)
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;
    for (final (Offset center, double length) in <(Offset, double)>[
      (const Offset(16, 7), 2.0),
      (const Offset(94, 17), 2.2),
      (const Offset(7, 33), 1.8),
    ]) {
      canvas.drawLine(
        center.translate(-length, 0),
        center.translate(length, 0),
        sparkle,
      );
      canvas.drawLine(
        center.translate(0, -length),
        center.translate(0, length),
        sparkle,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Basket of groceries used by the "Your orders" quick action.
class OrdersBasketArt extends StatelessWidget {
  const OrdersBasketArt({super.key, this.width = 44, this.height = 38});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: const _OrdersBasketPainter(),
    );
  }
}

class _OrdersBasketPainter extends CustomPainter {
  const _OrdersBasketPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 44.0, size.height / 38.0);

    final Paint stroke = Paint()
      ..color = const Color(0xFF3A3A3A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final Paint cream = Paint()..color = const Color(0xFFFBF3D6);
    final Paint white = Paint()..color = Colors.white;
    final Paint green = Paint()..color = const Color(0xFFE6EEC6);

    // Leafy greens behind the basket.
    final Path leaf = Path()
      ..moveTo(21.0, 16.0)
      ..cubicTo(17.2, 13.0, 17.8, 5.0, 22.0, 2.4)
      ..cubicTo(25.6, 6.4, 25.4, 12.4, 21.0, 16.0)
      ..close();
    canvas.drawPath(leaf, green);
    canvas.drawPath(leaf, stroke);
    final Path leaf2 = Path()
      ..moveTo(24.6, 15.2)
      ..cubicTo(23.4, 10.2, 27.0, 5.2, 31.0, 5.0)
      ..cubicTo(31.6, 9.8, 29.2, 14.0, 24.6, 15.2)
      ..close();
    canvas.drawPath(leaf2, green);
    canvas.drawPath(leaf2, stroke);
    canvas.drawLine(const Offset(22.0, 3.2), const Offset(21.2, 15.0), stroke);

    // Milk bottle.
    final Path bottle = Path()
      ..moveTo(11.4, 8.0)
      ..lineTo(11.4, 5.8)
      ..cubicTo(11.4, 5.0, 11.8, 4.6, 12.4, 4.6)
      ..lineTo(13.8, 4.6)
      ..cubicTo(14.4, 4.6, 14.8, 5.0, 14.8, 5.8)
      ..lineTo(14.8, 8.0)
      ..cubicTo(15.6, 8.8, 15.8, 9.6, 15.8, 10.6)
      ..lineTo(15.8, 15.2)
      ..cubicTo(15.8, 16.2, 15.0, 17.0, 14.0, 17.0)
      ..lineTo(12.2, 17.0)
      ..cubicTo(11.2, 17.0, 10.4, 16.2, 10.4, 15.2)
      ..lineTo(10.4, 10.6)
      ..cubicTo(10.4, 9.6, 10.6, 8.8, 11.4, 8.0)
      ..close();
    canvas.drawPath(bottle, white);
    canvas.drawPath(bottle, stroke);
    canvas.drawLine(const Offset(10.6, 10.6), const Offset(15.6, 10.6), stroke);
    canvas.drawRRect(
      RRect.fromLTRBR(
        11.2,
        2.4,
        15.0,
        4.8,
        const Radius.circular(1.0),
      ),
      white,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
        11.2,
        2.4,
        15.0,
        4.8,
        const Radius.circular(1.0),
      ),
      stroke,
    );

    // Basket rim.
    final RRect rim = RRect.fromLTRBR(
      4.0,
      16.0,
      40.0,
      21.4,
      const Radius.circular(2.6),
    );
    canvas.drawRRect(rim, cream);
    canvas.drawRRect(rim, stroke);

    // Basket body.
    final Path body = Path()
      ..moveTo(7.0, 21.4)
      ..lineTo(37.0, 21.4)
      ..lineTo(34.4, 34.4)
      ..cubicTo(34.2, 35.6, 33.2, 36.4, 32.0, 36.4)
      ..lineTo(12.0, 36.4)
      ..cubicTo(10.8, 36.4, 9.8, 35.6, 9.6, 34.4)
      ..close();
    canvas.drawPath(body, cream);
    canvas.drawPath(body, stroke);
    canvas.drawLine(const Offset(19.0, 27.6), const Offset(25.0, 27.6), stroke);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Tilted wallet with a rupee mark for the "Blinkit Money" quick action.
class MoneyWalletArt extends StatelessWidget {
  const MoneyWalletArt({super.key, this.width = 44, this.height = 38});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: const _MoneyWalletPainter(),
    );
  }
}

/// Heart illustration for the Wishlist quick action.
class WishlistHeartArt extends StatelessWidget {
  const WishlistHeartArt({super.key, this.width = 40, this.height = 36});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: const _WishlistHeartPainter(),
    );
  }
}

class _WishlistHeartPainter extends CustomPainter {
  const _WishlistHeartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 40.0, size.height / 36.0);

    final Path heart = Path()
      ..moveTo(20, 31.5)
      ..cubicTo(7.2, 22.8, 5.4, 14.8, 9.6, 10.4)
      ..cubicTo(13.6, 6.2, 18.4, 8.0, 20, 11.8)
      ..cubicTo(21.6, 8.0, 26.4, 6.2, 30.4, 10.4)
      ..cubicTo(34.6, 14.8, 32.8, 22.8, 20, 31.5)
      ..close();

    canvas.drawPath(
      heart,
      Paint()
        ..color = const Color(0xFFFF6B6B)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      heart,
      Paint()
        ..color = const Color(0xFF3A3A3A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.35
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MoneyWalletPainter extends CustomPainter {
  const _MoneyWalletPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 44.0, size.height / 38.0);
    canvas.translate(22, 20);
    canvas.rotate(-0.13);
    canvas.translate(-22, -20);

    final Paint stroke = Paint()
      ..color = const Color(0xFF3A3A3A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final RRect body = RRect.fromLTRBR(
      7.0,
      10.5,
      37.0,
      32.0,
      const Radius.circular(4.0),
    );
    canvas.drawRRect(body, Paint()..color = Colors.white);
    canvas.drawRRect(body, stroke);

    final RRect flap = RRect.fromLTRBR(
      7.0,
      8.0,
      37.0,
      14.6,
      const Radius.circular(4.0),
    );
    canvas.drawRRect(flap, Paint()..color = const Color(0xFFFBEAA4));
    canvas.drawRRect(flap, stroke);
    canvas.drawLine(const Offset(7.4, 14.6), const Offset(36.6, 14.6), stroke);

    final TextPainter rupee = TextPainter(
      text: const TextSpan(
        text: '\u20B9',
        style: TextStyle(
          fontFamily: ProfileTheme.fontFamily,
          fontSize: 13.5,
          fontWeight: FontWeight.w800,
          color: Color(0xFF3A3A3A),
          height: 1.0,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    rupee.paint(canvas, Offset(22 - rupee.width / 2, 21.0 - rupee.height / 2));

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Overlapping chat bubbles for the "Need help?" quick action.
class HelpBubblesArt extends StatelessWidget {
  const HelpBubblesArt({super.key, this.width = 44, this.height = 38});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: const _HelpBubblesPainter(),
    );
  }
}

class _HelpBubblesPainter extends CustomPainter {
  const _HelpBubblesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 44.0, size.height / 38.0);

    final Paint stroke = Paint()
      ..color = const Color(0xFF3A3A3A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    // Yellow bubble tucked behind the white one.
    final Path yellow = Path()
      ..moveTo(19.0, 11.0)
      ..cubicTo(27.0, 7.0, 35.5, 11.0, 36.0, 17.5)
      ..cubicTo(36.4, 22.0, 33.0, 25.5, 28.5, 26.0)
      ..lineTo(33.0, 32.5)
      ..lineTo(24.0, 27.0)
      ..cubicTo(17.0, 26.0, 14.0, 20.0, 16.0, 15.5)
      ..cubicTo(16.8, 13.5, 17.8, 12.0, 19.0, 11.0)
      ..close();
    canvas.drawPath(yellow, Paint()..color = const Color(0xFFFBEAA4));
    canvas.drawPath(yellow, stroke);

    // Front bubble.
    final Path bubble = Path()
      ..moveTo(11.0, 5.2)
      ..cubicTo(6.0, 5.2, 3.2, 8.6, 3.2, 13.0)
      ..cubicTo(3.2, 18.0, 7.0, 21.4, 12.0, 21.4)
      ..lineTo(15.2, 21.4)
      ..lineTo(10.2, 27.2)
      ..lineTo(19.0, 21.4)
      ..cubicTo(24.6, 21.4, 28.4, 18.0, 28.4, 13.0)
      ..cubicTo(28.4, 8.6, 25.6, 5.2, 20.6, 5.2)
      ..close();
    canvas.drawPath(bubble, Paint()..color = Colors.white);
    canvas.drawPath(bubble, stroke);

    final Paint line = Paint()
      ..color = const Color(0xFF3A3A3A)
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(10.0, 10.6), const Offset(21.6, 10.6), line);
    canvas.drawLine(const Offset(10.0, 15.0), const Offset(19.4, 15.0), line);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
