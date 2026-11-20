import 'package:flutter/material.dart';

/// Delivery address string matching Figma node 98:31.
///
/// Inspected Figma Properties:
/// - Node ID: 98:31
/// - Text: "HOME - B/h nature park, 130 manas ⌄"
/// - Dimensions: 231 x 16 px (hug)
/// - Font: Inter Regular (weight 400)
/// - Font size: 13 px
/// - Line height: Auto
/// - Color: #FFFFFF (Color(0xFFFFFFFF))
/// - Text align: Left
/// - Overflow: TextOverflow.ellipsis (responsive protection)
class DeliveryAddressText extends StatelessWidget {
  const DeliveryAddressText({
    super.key,
    this.text = 'HOME - B/h nature park, 130 manas ⌄',
  });

  final String text;

  static const TextStyle style = TextStyle(
    fontFamily: 'Inter',
    fontSize: 13.0,
    fontWeight: FontWeight.w400,
    color: Colors.white,
    letterSpacing: 0.0,
  );

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style,
      textAlign: TextAlign.left,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
