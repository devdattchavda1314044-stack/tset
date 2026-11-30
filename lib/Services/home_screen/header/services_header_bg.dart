import 'package:flutter/material.dart';

/// Background widget for the Services header.
///
/// The Services header uses the exact same raster as the Shop header
/// (`assets/header/header_bg.png`, 400 x 224 px logical, 800 x 448 px @2x).
/// Rendering the original asset keeps the red gradient pixel-identical to the
/// Shop header without duplicating or editing the Shop artwork.
class ServicesHeaderBackground extends StatelessWidget {
  const ServicesHeaderBackground({super.key});

  static const double width = 400.0;
  static const double height = 224.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset('assets/header/header_bg.png', fit: BoxFit.contain),
    );
  }
}
