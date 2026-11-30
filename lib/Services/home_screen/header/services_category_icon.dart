import 'package:flutter/material.dart';

/// Category icon matching the Shop Category header (23 x 23 px).
class ServicesCategoryIcon extends StatelessWidget {
  const ServicesCategoryIcon({
    super.key,
    required this.assetPath,
    this.size = referenceSize,
  });

  final String assetPath;
  final double size;

  static const double referenceSize = 23.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        assetPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
      ),
    );
  }
}
