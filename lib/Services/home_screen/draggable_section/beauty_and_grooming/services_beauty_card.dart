import 'package:flutter/material.dart';

import 'services_beauty_data.dart';

/// One Beauty and Grooming image card. The gradient and white label are part
/// of the extracted reference artwork, preserving the original crop exactly.
class ServicesBeautyCard extends StatelessWidget {
  const ServicesBeautyCard({
    super.key,
    required this.item,
    required this.width,
    required this.height,
    required this.scale,
  });

  final ServicesBeautyItem item;
  final double width;
  final double height;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          ServicesBeautyData.cornerRadius * scale,
        ),
        child: Image.asset(
          item.asset,
          width: width,
          height: height,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.high,
          semanticLabel: item.label.replaceAll('\n', ' '),
        ),
      ),
    );
  }
}
