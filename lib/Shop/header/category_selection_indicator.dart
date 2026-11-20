import 'package:flutter/material.dart';

/// Selection indicator matching Figma node 98:47.
///
/// Dimensions: 37 x 3 px, fill #FFFFFF, corner radius 2.
class CategorySelectionIndicator extends StatelessWidget {
  const CategorySelectionIndicator({
    super.key,
    this.width = referenceWidth,
    this.height = referenceHeight,
  });

  final double width;
  final double height;

  static const double referenceWidth = 37.0;
  static const double referenceHeight = 3.0;
  static const double cornerRadius = 2.0;
  static const Color color = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(cornerRadius),
      ),
    );
  }
}
