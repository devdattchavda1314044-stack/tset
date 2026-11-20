import 'package:flutter/material.dart';

class CartTokens {
  static const double referenceWidth = 1080;
  static const Color pageBg = Color(0xFFF5F6FB);
  static const Color white = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF363636);
  static const Color muted = Color(0xFF737D91);
  static const Color green = Color(0xFF328616);
  static const Color border = Color(0xFFF0F0F2);
  static const Color divider = Color(0xFFF4F4F7);
  static const String font = 'Montserrat';

  static double scaleOf(BuildContext context) =>
      MediaQuery.sizeOf(context).width / referenceWidth;

  static TextStyle textStyle({
    required double size,
    required FontWeight weight,
    required Color color,
    required double heightPx,
    required double scale,
  }) {
    return TextStyle(
      fontFamily: font,
      fontSize: size * scale,
      fontWeight: weight,
      height: heightPx / size,
      color: color,
    );
  }
}
