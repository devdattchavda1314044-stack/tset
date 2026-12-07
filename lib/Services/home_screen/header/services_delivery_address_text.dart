import 'package:flutter/material.dart';

/// Services header delivery address string matching the Shop Category header.
///
/// The Shop header renders Figma node 98:31 with Inter Regular 13 px text,
/// single line with ellipsis overflow. This Services copy keeps the same
/// typography and overflow behaviour in white so it stays legible on the
/// `#00439C` Services header.
class ServicesDeliveryAddressText extends StatelessWidget {
  const ServicesDeliveryAddressText({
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
