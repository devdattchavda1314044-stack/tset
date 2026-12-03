import 'package:flutter/material.dart';

import 'christmas_services_style.dart';

/// Paints the whole Christmas category strip in one pass.
///
/// Every tab occupies one slot on a shared baseline. The sides of each tab
/// slant outward from a narrow rounded top to a wide foot, so neighbouring
/// outlines converge and meet before the baseline instead of forming isolated
/// rounded boxes. The selected tab is filled with the content green, painted
/// above its neighbours, and left open at the bottom so it merges with the
/// provider area. Its wider flare covers the neighbours' feet, exactly like the
/// reference.
class ChristmasCategoryStripPainter extends CustomPainter {
  const ChristmasCategoryStripPainter({
    required this.tabCount,
    required this.selectedIndex,
    required this.tabWidth,
    required this.menuHeight,
    required this.scale,
    required this.borderWidth,
  });

  final int tabCount;
  final int selectedIndex;
  final double tabWidth;
  final double menuHeight;
  final double scale;
  final double borderWidth;

  @override
  void paint(Canvas canvas, Size size) {
    if (tabCount <= 0 || tabWidth <= 0 || menuHeight <= 0) {
      return;
    }

    final List<Path> paths = <Path>[
      for (int index = 0; index < tabCount; index++)
        _tabPath(index, selected: index == selectedIndex),
    ];

    // Red tabs first so their adjoining feet form one continuous outline.
    for (int index = 0; index < tabCount; index++) {
      if (index == selectedIndex) {
        continue;
      }
      canvas.drawPath(
        paths[index],
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: const <Color>[
              ChristmasServicesStyle.tabGradientTop,
              ChristmasServicesStyle.tabGradientBottom,
            ],
          ).createShader(_tabBounds(index)),
      );
    }

    for (int index = 0; index < tabCount; index++) {
      if (index == selectedIndex) {
        continue;
      }
      canvas.drawPath(paths[index], _borderPaint);
    }

    // The selected tab overlays the feet of both neighbours, exactly like the
    // reference, and carries no bottom border.
    canvas.drawPath(
      paths[selectedIndex],
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Color(0xFF143B2D),
            ChristmasServicesStyle.contentBackground,
          ],
        ).createShader(_tabBounds(selectedIndex)),
    );

    canvas.drawPath(
      _tabPath(selectedIndex, selected: true, closeBottom: false),
      _borderPaint,
    );
  }

  Paint get _borderPaint => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = borderWidth
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..color = ChristmasServicesStyle.gold;

  Rect _tabBounds(int index) {
    final double left = index * tabWidth;
    return Rect.fromLTRB(
      left,
      menuHeight - _bodyHeight(index),
      left + tabWidth,
      menuHeight,
    );
  }

  double _bodyHeight(int index) {
    return index == selectedIndex
        ? ChristmasServicesStyle.selectedTabHeight * scale
        : ChristmasServicesStyle.tabHeight * scale;
  }

  /// One tab silhouette on the shared baseline.
  ///
  /// The sides are cubic curves spanning the whole body: they leave the rounded
  /// shoulders vertically and reach the feet vertically, while bowing outward
  /// in between. Unselected tabs use a gentle, even bow; the selected tab stays
  /// close to vertical for longer at the top and flares harder near the
  /// baseline, so it slips beneath its neighbours' feet.
  Path _tabPath(
    int index, {
    required bool selected,
    bool closeBottom = true,
  }) {
    final double left = index * tabWidth;
    final double right = left + tabWidth;
    final double top = menuHeight - _bodyHeight(index);
    final double radius = ChristmasServicesStyle.tabCornerRadius * scale;
    final double sideInset = ChristmasServicesStyle.tabSideInset * scale;
    final double bottomRadius =
        ChristmasServicesStyle.tabBottomRadius * scale;
    final double flare =
        selected ? ChristmasServicesStyle.selectedTabFlare * scale : 0;
    final double baseLeft = left - flare;
    final double baseRight = right + flare;
    final double topLeft = left + sideInset;
    final double topRight = right - sideInset;
    final double shoulder = top + radius;
    final double sideBottom = menuHeight - bottomRadius;
    final double sideHeight = sideBottom - shoulder;
    final double bottomBend = selected ? 0.18 : 0.28;
    final double topBend = selected ? 0.48 : 0.34;

    final Path path = Path()
      ..moveTo(baseLeft + bottomRadius, menuHeight)
      ..quadraticBezierTo(baseLeft, menuHeight, baseLeft, sideBottom)
      ..cubicTo(
        baseLeft,
        sideBottom - sideHeight * bottomBend,
        topLeft,
        shoulder + sideHeight * topBend,
        topLeft,
        shoulder,
      )
      ..quadraticBezierTo(topLeft, top, topLeft + radius, top)
      ..lineTo(topRight - radius, top)
      ..quadraticBezierTo(topRight, top, topRight, shoulder)
      ..cubicTo(
        topRight,
        shoulder + sideHeight * topBend,
        baseRight,
        sideBottom - sideHeight * bottomBend,
        baseRight,
        sideBottom,
      )
      ..quadraticBezierTo(
        baseRight,
        menuHeight,
        baseRight - bottomRadius,
        menuHeight,
      );

    if (closeBottom) {
      path.close();
    }
    return path;
  }

  @override
  bool shouldRepaint(covariant ChristmasCategoryStripPainter oldDelegate) {
    return oldDelegate.tabCount != tabCount ||
        oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.tabWidth != tabWidth ||
        oldDelegate.menuHeight != menuHeight ||
        oldDelegate.scale != scale ||
        oldDelegate.borderWidth != borderWidth;
  }
}
