import 'package:flutter/material.dart';

/// Selection indicator matching the Shop Category header.
///
/// Dimensions: 37 x 3 px, white fill, corner radius 2.
class ServicesCategorySelectionIndicator extends StatelessWidget {
  const ServicesCategorySelectionIndicator({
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
