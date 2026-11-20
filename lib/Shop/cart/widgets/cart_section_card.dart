import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';

class CartSectionCard extends StatelessWidget {
  const CartSectionCard({
    super.key,
    required this.scale,
    required this.height,
    required this.child,
    this.radius = 40,
    this.padding,
    this.color = CartTokens.white,
    this.gradient,
    this.border,
    this.clip = true,
  });

  final double scale;
  final double height;
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color color;
  final Gradient? gradient;
  final BoxBorder? border;
  final bool clip;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1014 * scale,
      height: height * scale,
      margin: EdgeInsets.symmetric(horizontal: 33 * scale),
      padding: padding,
      clipBehavior: clip ? Clip.antiAlias : Clip.none,
      decoration: BoxDecoration(
        color: gradient == null ? color : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius * scale),
        border: border,
      ),
      child: child,
    );
  }
}
