import 'package:flutter/material.dart';

/// Delivery arrival time estimate text matching Figma node 98:30.
///
/// Inspected Figma Properties:
/// - Node ID: 98:30
/// - Text: "8 minutes"
/// - Dimensions: 124 x 25 px (hug)
/// - Font: Inter Extra Bold (weight 800)
/// - Font size: 25 px
/// - Line height: 100% (height: 1.0)
/// - Color: #FFFFFF (Color(0xFFFFFFFF))
/// - Text align: Left
class DeliveryTimeText extends StatelessWidget {
  const DeliveryTimeText({super.key, this.text = '8 minutes'});

  final String text;

  static const TextStyle style = TextStyle(
    fontFamily: 'Inter',
    fontSize: 25.0,
    fontWeight: FontWeight.w800,
    height: 1.0,
    color: Colors.white,
    letterSpacing: 0.0,
  );

  @override
  Widget build(BuildContext context) {
    return Text(text, style: style, textAlign: TextAlign.left);
  }
}
