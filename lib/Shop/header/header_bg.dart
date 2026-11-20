import 'package:flutter/material.dart';

/// Background widget for the festive Header, rendered as a single PNG asset
/// exported from Figma (frame 98:4). The original logical size of the source
/// frame is 400 x 224 px; the asset is the 2x rasterisation (800 x 448 px).
class HeaderBackground extends StatelessWidget {
  const HeaderBackground({super.key});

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
