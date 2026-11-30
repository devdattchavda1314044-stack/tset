import 'package:flutter/material.dart';

/// Services header delivery arrival estimate matching the Shop Category
/// header.
///
/// The Shop header renders Figma node 98:30 with Inter Extra Bold 25 px white
/// text at a 1.0 line height. This Services copy keeps the same typography
/// and colour so the header is visually identical apart from the background.
class ServicesDeliveryTimeText extends StatelessWidget {
  const ServicesDeliveryTimeText({super.key, this.text = '8 minutes'});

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
