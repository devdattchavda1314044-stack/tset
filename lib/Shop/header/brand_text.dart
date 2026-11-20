import 'package:flutter/material.dart';

/// Blinkit brand prefix text matching Figma node 98:29.
///
/// Inspected Figma Properties:
/// - Node ID: 98:29
/// - Text: "Blinkit in"
/// - Dimensions: 47 x 13 px (hug)
/// - Font: Inter Bold (weight 700)
/// - Font size: 11 px
/// - Line height: Auto
/// - Color: #FFFFFF (Color(0xFFFFFFFF))
/// - Text align: Left
class BrandText extends StatelessWidget {
  const BrandText({super.key, this.text = 'Blinkit in'});

  final String text;

  static const TextStyle style = TextStyle(
    fontFamily: 'Inter',
    fontSize: 11.0,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: 0.0,
  );

  @override
  Widget build(BuildContext context) {
    return Text(text, style: style, textAlign: TextAlign.left);
  }
}
