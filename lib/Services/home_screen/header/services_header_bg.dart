import 'package:flutter/material.dart';

/// Pure-blue background for the Services header.
///
/// The header is a flat [color] (`#00439C`) surface that matches the supplied
/// Winter Sale banner directly below it. Dark surfaces need light status-bar
/// glyphs, which the header's [AnnotatedRegion] provides.
class ServicesHeaderBackground extends StatelessWidget {
  const ServicesHeaderBackground({
    super.key,
    required this.width,
    required this.height,
  });

  static const Color color = Color(0xFF00439C);

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: const ColoredBox(color: color),
    );
  }
}
