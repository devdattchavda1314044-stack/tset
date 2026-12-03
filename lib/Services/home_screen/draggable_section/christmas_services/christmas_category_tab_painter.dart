import 'package:flutter/material.dart';

import 'christmas_services_style.dart';

/// Paints the whole Christmas category strip in one pass.
///
/// Every tab occupies one slot on a shared baseline. The outline is built as
/// one continuous path: rounded shoulders, cubic side curves and one unbroken
/// golden baseline. Neighbouring tabs touch at the baseline, while the selected
/// tab flares over their feet and deliberately omits its own bottom stroke so
/// it opens directly into the provider content below.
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

    final List<_TabShape> shapes = <_TabShape>[
      for (int index = 0; index < tabCount; index++)
        _buildShape(index, selected: index == selectedIndex),
    ];

    // Red tabs and their shared baseline first.
    final Path unselectedBorder = Path();
    for (int index = 0; index < tabCount; index++) {
      if (index == selectedIndex) continue;
      canvas.drawPath(
        shapes[index].fill,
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
      unselectedBorder.addPath(shapes[index].outline, Offset.zero);
    }
    canvas.drawPath(unselectedBorder, _borderPaint);

    // Selected tab is painted last: its flare covers the neighbours' feet and
    // its open bottom leaves no dividing line above the content section.
    final _TabShape selectedShape = shapes[selectedIndex];
    canvas.drawPath(
      selectedShape.fill,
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
    canvas.drawPath(selectedShape.outline, _borderPaint);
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
    return (index == selectedIndex
            ? ChristmasServicesStyle.selectedTabHeight
            : ChristmasServicesStyle.tabHeight) *
        scale;
  }

  _TabShape _buildShape(int index, {required bool selected}) {
    final double left = index * tabWidth;
    final double right = left + tabWidth;
    final double top = menuHeight - _bodyHeight(index);
    final double radius = ChristmasServicesStyle.tabCornerRadius * scale;
    final double inset = ChristmasServicesStyle.tabSideInset * scale;
    final double foot = ChristmasServicesStyle.tabFootHeight * scale;
    final double flare = selected
        ? ChristmasServicesStyle.selectedTabFlare * scale
        : 0;
    final double baseLeft = left - flare;
    final double baseRight = right + flare;
    final double topLeft = left + inset;
    final double topRight = right - inset;
    final double shoulderY = top + radius;
    final double footY = menuHeight - foot;
    final double sideHeight = footY - shoulderY;

    // Filled silhouette is always closed, even for the selected tab.
    final Path fill = Path()
      ..moveTo(topLeft + radius, top)
      ..lineTo(topRight - radius, top)
      ..quadraticBezierTo(topRight, top, topRight, shoulderY)
      ..cubicTo(
        topRight,
        shoulderY + sideHeight * 0.55,
        baseRight,
        footY,
        baseRight,
        menuHeight,
      )
      ..lineTo(baseLeft, menuHeight)
      ..cubicTo(
        baseLeft,
        footY,
        topLeft,
        shoulderY + sideHeight * 0.55,
        topLeft,
        shoulderY,
      )
      ..quadraticBezierTo(topLeft, top, topLeft + radius, top)
      ..close();

    // Stroke outline omits the bottom edge of the selected tab.
    final Path outline = Path()
      ..moveTo(topLeft + radius, top)
      ..lineTo(topRight - radius, top)
      ..quadraticBezierTo(topRight, top, topRight, shoulderY)
      ..cubicTo(
        topRight,
        shoulderY + sideHeight * 0.55,
        baseRight,
        footY,
        baseRight,
        menuHeight,
      );

    if (selected) {
      outline.moveTo(baseLeft, menuHeight);
    } else {
      outline.lineTo(baseLeft, menuHeight);
    }

    outline
      ..cubicTo(
        baseLeft,
        footY,
        topLeft,
        shoulderY + sideHeight * 0.55,
        topLeft,
        shoulderY,
      )
      ..quadraticBezierTo(topLeft, top, topLeft + radius, top);

    return _TabShape(fill: fill, outline: outline);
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

class _TabShape {
  const _TabShape({required this.fill, required this.outline});

  final Path fill;
  final Path outline;
}
