import 'package:flutter/material.dart';

/// Services header brand prefix text matching the Shop Category header.
///
/// The Shop header renders Figma node 98:29 with Inter Bold 11 px text. This
/// Services copy keeps the same typography in white so it stays legible on the
/// `#00439C` Services header.
class ServicesBrandText extends StatelessWidget {
  const ServicesBrandText({super.key, this.text = 'Blinkit in'});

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
